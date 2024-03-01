From: "alissa-tung" <alissa-tung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The default binary path of `erlang` is not correct
Date: Fri, 01 Mar 2024 13:52:58 +0000
Message-ID: <292585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292585
X-GitHub-Login: alissa-tung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run 'nixpkgs#erlang'
error: unable to execute '/nix/store/j1i05whg8r2m66lh8an0pwrfjf3c5wil-erlang-25.3.2.9/bin/erlang': No such file or directory

ls /nix/store/j1i05whg8r2m66lh8an0pwrfjf3c5wil-erlang-25.3.2.9/bin/
ct_run  dialyzer  epmd  erl  erlc  erl_call  escript  run_erl  to_erl  typer
```

the repl is `erl`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292585
