From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opam-publish create_process failed.
Date: Mon, 15 Apr 2024 21:19:37 +0000
Message-ID: <304372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304372
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to run opam-publish, but running it gives an error, as shown below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Running the following command causes the problem:
```
$ nix run "nixpkgs#opam-publish"
[ERROR] Uncaught exception: /nix/store/zv7ai1mjvsd32z60pxa85xcffhi6l917-ocaml5.1.1-opam-publish-2.3.0/bin/opam-publish: "create_process"
        failed on /nix/store/czis9iqs3ph8rxkndks4lf2qgh752yf4-which-2.21/bin/: Permission denied
```
### Expected behavior
I could just be using this wrong, but I'd expect `opam publish` to run?

### Notify maintainers

@Niols

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304372
