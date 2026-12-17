defmodule TagAsh.Config do
  @moduledoc "Runtime configuration supplied by the host application."

  @doc "The Ecto repository used by TagAsh resources."
  @spec repo!() :: module()
  def repo! do
    Application.get_env(:tag_ash, :repo) ||
      raise """
      TagAsh requires a host repository:

          config :tag_ash, repo: MyApp.Repo
      """
  end

  @doc false
  @spec repo!(module() | map(), atom()) :: module() | nil
  # Spark verifies the DSL before a standalone consumer supplies a repository.
  # Runtime reads and writes still require the configured host repository.
  def repo!(%{}, _context), do: Application.get_env(:tag_ash, :repo)
  def repo!(_resource, _context), do: repo!()
end
