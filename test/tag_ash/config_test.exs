defmodule TagAsh.ConfigTest do
  use ExUnit.Case, async: false

  test "standalone DSL checks can run before a host supplies the runtime repository" do
    original = Application.fetch_env!(:tag_ash, :repo)
    on_exit(fn -> Application.put_env(:tag_ash, :repo, original) end)

    assert TagAsh.Config.repo!(%{}, :mutate) == original

    Application.delete_env(:tag_ash, :repo)

    assert TagAsh.Config.repo!(%{}, :mutate) == nil

    assert_raise RuntimeError, ~r/TagAsh requires a host repository/, fn ->
      TagAsh.Config.repo!(TagAsh.Resources.Tag, :mutate)
    end
  end
end
