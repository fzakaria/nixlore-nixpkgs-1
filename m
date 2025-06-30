From: "Tony-Klink" <Tony-Klink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: bus error on startup
Date: Mon, 30 Jun 2025 05:36:32 +0000
Message-ID: <421165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421165
X-GitHub-Login: Tony-Klink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Steam stopped working after the latest package update

### Steps to reproduce

`nix flake update` to the latest nix-unstable
run `steam` command

### Expected behaviour

steam application should run

### Screenshots

_No response_

### Relevant log output

```console
steamwebhelper.sh[33499]: Using supervisor /home/user/.steam/root/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[33499]: Starting steamwebhelper under bootstrap steamrt steam runtime via: /home/user/.local/share/Steam/steamrt64/steam-runtime-steamrt/_v2-entry-point
steamwebhelper.sh[33499]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[33499]: Starting steamwebhelper with steamrt steam runtime at /home/user/.local/share/Steam/steamrt64/steam-runtime-steamrt/_v2-entry-point
/home/user/.local/share/Steam/steam.sh: line 960: 33338 Bus error               (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421165
