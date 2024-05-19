From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim 0.10.0: 'markdown-inline' is not a valid language name
Date: Sun, 19 May 2024 00:17:49 +0000
Message-ID: <312763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312763
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`:checkhealth` produces an error:

![image](https://github.com/NixOS/nixpkgs/assets/68922389/2e053367-036a-4237-b393-09f09486bbbd)

In text:
```
ERROR Parser "markdown-inline" failed to load (path: /nix/store/56npzg1c0a0m0dhmfq3alxsfsbv88fr8-neovim-unwrapped-0.10.0/lib/nvim/parser/markdown-inline.so): ....10.0/share/nvim/runtime/lua/vim/treesitter/language.lua:101: 'markdown-inline' is not a valid language name
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nvim -u NONE`
2. `:checkhealth`

### Notify maintainers

@manveru @rvolosatovs

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312763
