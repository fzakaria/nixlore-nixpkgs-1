From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `clang-tools_17` undefined variable
Date: Tue, 12 Dec 2023 10:31:47 +0000
Message-ID: <273744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273744
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even though the package is in the NixPackages search , while building it is an 
` error: undefined variable 'clang-tools_17' `

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `clang-tools_17` to `packages`
2. try to build


### Expected behavior
Clang tools 17 to be installed 

### Screenshots
![2023-12-11_13-54-29_clang](https://github.com/NixOS/nixpkgs/assets/61395246/27e0630c-6907-40e8-b798-ab5b2c096b73)

### Additional context
Add any other context about the problem here.
https://github.com/LamprosPitsillos/nixos-config/blob/main/flake.lock
My flake lock along with the rest of my conf

### Notify maintainers
@Patryk27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/aiv01710wqn2b7hms2253d1cq89kdzh8-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273744
