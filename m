From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: just: enable completions for other shell types
Date: Sat, 05 Apr 2025 14:40:07 +0000
Message-ID: <396359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396359
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the package installs completions for `bash`, `fish` and `zsh` by invoking the `just --completions` command and saving the output to disk.

The program also provides completions for other shells:
```
$ nix run nixpkgs#just -- --completions 
error: a value is required for '--completions <SHELL>' but none was supplied
  [possible values: bash, elvish, fish, nushell, powershell, zsh]
```
At least completions for nushell and elvish could be added. I am not sure if the used `installShellCompletion` command supporst other shells though.

*Maintainers*:

@xrelkd @06kellyjac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396359
