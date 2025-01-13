From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: after 24.11 update, `rust-analyzer`, `arrterian.nix-env-selector`, and `vscode` no longer work together
Date: Mon, 13 Jan 2025 13:43:15 +0000
Message-ID: <373450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373450
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

after updating to 24.11, rust-analyzer cannot typecheck rust code when used with `arrterian.nix-env-selector` and `vscode`, because it produces errors like "`/tmp/nix-shell-?????-0/rustc?????: No such file or directory`", where "?" replaces one alphanumeric character.

## Steps to reproduce

Steps to reproduce the behavior:

1. install vscode, with rust-analyzer and arrterian.nix-env-selector
2. try to open a rust project with nix-env-selector configured
3. see that rust-analyzer is yellow
4. click on it, revealing the error

## Expected behavior

it should work the way it did before

## Screenshots

![the mentioned error](https://github.com/user-attachments/assets/cd76dbe9-90d0-4104-8a1d-9166a3735dd8)

## Metadata
```
[lily@dawn:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.712148.edf04b75c13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

i don't know whose fault this is. i was going to ping the maintainers of rust-lang.rust-analyzer, but there aren't any listed

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373450
