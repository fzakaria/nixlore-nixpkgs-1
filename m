From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsi686Linux.ncurses5
Date: Fri, 03 May 2024 12:16:44 +0000
Message-ID: <308784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308784
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#pkgsi686Linux.ncurses5` 

### Build log

```
error: builder for '/nix/store/qrblidcrxqb8mb1llys1rah4r33ipxmc-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/qrblidcrxqb8mb1llys1rah4r33ipxmc-ncurses-abi5-compat-6.4.drv.chroot/nix/store/qjy34z05zcnl9bvv9p99mz9ws06ykk4l-ncurses-abi5-compat-6.4-dev'
```

### Additional context

I stumbled upon this Issue in https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2086270230, much more context can be seen in that PR

### Notify maintainers

! split ncurses into dev output: @vcunat 

last commit in ncurses: @ConnorBaker 
also output related commits in ncurses: @dezgeg
added i686pkgsLinux.ncurses to android build tools: @Artturin @hadilq 

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308784
