From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My Emacs installation emits a warning
Date: Sat, 25 May 2024 13:57:48 +0000
Message-ID: <314602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The message below appears while running Emacs:

>
> ⛔ Warning (emacs): The ‘:bind-into’ with a map minibuffer-mode-map is considered unreliable, and will be deprecated.
> ⛔ Warning (emacs): The ‘:bind-into’ with a map isearch-mode-map is considered unreliable, and will be deprecated.
>

### Steps To Reproduce

> [user@system:~]$ emacs

### Expected behavior

No warning.

### Additional context

My configuration for HM and NixOS:

https://github.com/atorres1985-junkyard/etc/

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

> error:
>        … while calling the 'import' builtin
>          at «string»:1:18:
>             1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
>              |                  ^
> 
>        … while realising the context of a path
> 
>        … while calling the 'findFile' builtin
>          at «string»:1:25:
>             1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
>              |                         ^
> 
>        error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314602
