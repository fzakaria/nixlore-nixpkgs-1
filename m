From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modrinth Freezes at `pnpm build`
Date: Thu, 31 Oct 2024 11:50:26 +0000
Message-ID: <352586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352586
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Basically pnpm goes stuck at builiding vite and according to btop it is sleeping.

My config files are [here](https://github.com/eveeifyeve/dotfiles)
That if you wanted to checkout what is freazing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `modrinth` to home manager packages.
2. Rebuild your flake config using `sudo nixos-rebuild switch --flake <path> `
3. Open btop and it says `pnpm` is sleeping

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
Btop:
![image](https://github.com/user-attachments/assets/6239c1de-4e93-4038-a5a5-8b3927d24098)

[Nh](https://github.com/viperML/nh) Build
![image](https://github.com/user-attachments/assets/b650ac99-4031-42bb-b353-d41b64cbb2db)

If applicable, add screenshots to help explain your problem.

### Additional context
Just to note it's not a nh problem I have tried it without nh and the same thing happens.

### Notify maintainers

@getchoo

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241027.0fcb98a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/93haqkb7bl8l90vpfqgkygrd5l13gafm-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352586
