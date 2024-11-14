From: "mitchnemirov" <mitchnemirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GAM package does not function
Date: Thu, 14 Nov 2024 19:39:46 +0000
Message-ID: <355980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355980
X-GitHub-Login: mitchnemirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

GAM package does not run successfully after install.
Attempting to run `gam` with or without arguments throws `ERROR: [Errno 2] No such file or directory`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add `gam` to `environment.systemPackages` in nix configuration
    ```
    environment.systemPackages = with pkgs; [
      gam
    ];
    ```
2. Run `sudo nixos-rebuild switch --flake .#HOSTNAME`
3. Run `gam` (with or without arguments)

## Expected behavior

GAM package should function as intended, allowing for Google Cloud project authentication and general usage.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241103.3c2f1c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/nw0lirvapk8bkf2c0npkwdrbzpckrqz5-source`
```

## Notify maintainers

@thanegill 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355980
