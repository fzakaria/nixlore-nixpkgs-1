From: "BeanGalSolina" <BeanGalSolina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: when starting minecraft through prismlauncher screen flickers after loading screen
Date: Tue, 21 Nov 2023 18:26:03 +0000
Message-ID: <269017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269017
X-GitHub-Login: BeanGalSolina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Minecraft flickers red or black when starting through prismlauncher

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install latest prismlauncher
2. Run Minecraft
3. Wait for loading to finish

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
Video because screenshot wont work
[out.webm](https://github.com/NixOS/nixpkgs/assets/69465699/e2e49054-65c0-4471-9849-1ec5edab75bd)


### Additional context
When starting older versions, it complains about no glibc

### Metadata 
(I use flakes)
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269017
