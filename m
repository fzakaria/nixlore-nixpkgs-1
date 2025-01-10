From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qwerty-fr can't be used as kb_layout in hyprland
Date: Fri, 10 Jan 2025 21:15:05 +0000
Message-ID: <372753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372753
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After installing qwerty-fr in my flake and updating my hypr input config, I get an hypr error after rebuild.

## Steps To Reproduce

Steps to reproduce the behavior:

1. add `qwerty-fr` to `environment.systemPackages`
2. add `kb_layout us_qwerty-fr` to `input {}` in `hypr/userprefs.conf`
3. `sudo nixos-rebuild switch --flake .`

## Expected behavior

hypr should reload without error.

## Screenshots

![image](https://github.com/user-attachments/assets/ac235dbd-32a5-4b5b-8ed4-ab50e421c25b)

## Additional context


As [per this comment](https://github.com/qwerty-fr/qwerty-fr/issues/93#issuecomment-2584113874), setting `kb_layout us_qwerty-fr` works in arch linux. 
Assuming a keyboard layout discovery issue in nixos.

## Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`
```

## Notify maintainers

@Sigmanificient @potb 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372753
