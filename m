From: "trim21" <trim21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: segmentation fault nodejs 20
Date: Wed, 09 Oct 2024 04:05:04 +0000
Message-ID: <347403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347403
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I'm running nixpkgs on debian 12, and try to use nodejs 20

but it report segmentation fault and failed to run ldd on nodejs binary.

It works fine with node22

### Steps To Reproduce
Steps to reproduce the behavior:
1. install nix in single user mode
2. `nix profile install nixpkgs#nodejs_20` from unstable channel
3. try start nodejs with `node --version`

output `[1]    876655 segmentation fault  node --version`

### Expected behavior
A clear and concise description of what you expected to happen.

should show version normally

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@aduh95

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/6f0a5rlnjd0fq36msy5fk00yjkwqlgk2-nix-info
copying path '/nix/store/6f0a5rlnjd0fq36msy5fk00yjkwqlgk2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-26-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/home/trim21/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347403
