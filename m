From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCad: Segmentation fault
Date: Sun, 23 Mar 2025 13:47:44 +0000
Message-ID: <392387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392387
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

KiCad wouldn't launch

### Steps to reproduce

I temporarily install `kicad` using the following command:

```bash
nix-shell -p kicad
```

and when I launch kicad I get just the following output:

```
Segmentation fault (Speicherabzug geschrieben)
```

### Expected behaviour

Some window should open?
### Relevant log output

> Tell me how I can get my hands on the log output and I will share it. I had no progress with trying my hands on `gdb` as I've never used it before

```console

```

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250319.b75693f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/xnws56qm6sg7yc7dbw62c1y24s9jhcpf-source`
```

### Notify maintainers

@evils 
@Sigmanificient 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392387
