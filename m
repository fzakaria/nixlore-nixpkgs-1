From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CSFML: Segfault on CSFML when compiling with Asan
Date: Mon, 27 Nov 2023 20:48:03 +0000
Message-ID: <270486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270486
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Compiling any CSFML application with `-fsanitiez=address` causes the application to segfault on start

### Steps To Reproduce
Steps to reproduce the behavior:
- Make a small CSFML project, Opening a windows & closing it.
- Compile with ASAN

### Expected behavior
CSFML should be able to run with sanitizers

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/53050011/90c76a38-57ed-4143-932f-13644a9c6e96)
### Additional context
Add any other context about the problem here.

### Notify maintainers

@jpdoyle 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[$] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.20231030.017ef21`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - channels(sigmanificient): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270486
