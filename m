From: "Quackification" <Quackification@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: VirtualBox with kvm patch
Date: Mon, 30 Dec 2024 05:51:42 +0000
Message-ID: <369311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369311
X-GitHub-Login: Quackification
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. enable virtualbox with kvm in configuration.nix
2. rebuild switch

## Build log

Build Log
```

trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20240828/kvm-backend-7.1.4-dev-20240828.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0    >
curl: (22) The requested URL returned error: 404
error: cannot download virtualbox-7.1.4-kvm-dev-20240828.patch from any mirror
```
[## Additional context]
(https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20240828/kvm-backend-7.1.4-dev-20240828.patch) does not exist

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 24.11 (Vicuna), 24.11.20241227.d49da4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/salp9r9j3pj9cwqf06wchs16hy8g882k-source`

## Notify maintainers

@svanderburg @blitz @FriedrichAltheide

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369311
