From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv misses dconf profile
Date: Wed, 06 Nov 2024 09:02:09 +0000
Message-ID: <353975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GTK program built with build-fhsenv-bubblewrap like Lutris misses profile created via `programs.dconf.profiles`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Lutris
2. Provide settings like theme via `programs.dconf.profiles`
3. Run Lutris

### Expected behavior
dconf profile linked in FHS environment of Lutris, so Lutris applies theme or other GTK settings

### Additional context
build-fhsenv-bubblewrap should link /etc/dconf into FHS [like these](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L55)

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```

---

## Notify maintainers

@K900 @SuperSandro2000 @Atemu

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353975
