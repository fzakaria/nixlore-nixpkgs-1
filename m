From: "Spatenheinz" <Spatenheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker build does not work
Date: Thu, 06 Jun 2024 14:15:10 +0000
Message-ID: <317765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317765
X-GitHub-Login: Spatenheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot use docker build. It was not a problem before I upgraded to 24.11.20240529.ad57eef (Vicuña)
Now it references build wrong.
Running the following:
```
❯ docker build
docker: 'buildx' is not a docker command.
See 'docker --help'
```
This is indeed wrong, and I guess there might be something wrong with the nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. docker build

### Expected behavior
docker build to work.

### Screenshots

### Additional context
my issue @ docker: https://github.com/docker/cli/issues/5124

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/vsbi6gfwf2bdamw0d0d9xndb1rrxfnbk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317765
