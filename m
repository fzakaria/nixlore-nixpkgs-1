From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loupe: argument list too long (error 7)
Date: Wed, 12 Jun 2024 12:59:52 +0000
Message-ID: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running loupe throws error.

### Steps To Reproduce
1. run `loupe ./foo.jpg` in a terminal emulator

### Expected behavior
Loupe shows me the image

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/68757440/a5486a1b-433b-49ef-9142-9ce0433cf1dc)

### Additional context

I think this is related to the vendored `glycin-loaders`?

https://github.com/NixOS/nixpkgs/blob/209a02747d1fc9323fda2befcf4bca63e2859a7a/pkgs/by-name/gl/glycin-loaders/package.nix#L63-L66

### Notify maintainers

@06kellyjac
@bobby285271
@hedning
@jtojnar
@dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (骆马), 24.11.20240611.f7207ad`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319321
