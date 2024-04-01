From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.enhanced-osk: hardcoded path to `/usr/share`
Date: Mon, 01 Apr 2024 19:49:27 +0000
Message-ID: <300773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300773
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `gnomeExtensions.enhanced-osk` package hardcodes the path `/usr/share/gnome-shell/gnome-shell-osk-layouts.gresource`, rendering the extension unusable on NixOS.

### Steps To Reproduce
1. Set up GNOME
2. Add the package to `environment.systemPackages`
3. Attempt to enable the shell extension in the GNOME extensions GUI

### Expected behavior
The extension starts successfully, grabbing the mentioned file from the nix store.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/28735087/0d2b0056-3f25-4d30-839b-fe170510af4b)

### Notify maintainers

@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300773
