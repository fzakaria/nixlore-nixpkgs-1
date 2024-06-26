From: "bratfizyk" <bratfizyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error while creating a DigitalOcean image file
Date: Wed, 26 Jun 2024 07:00:36 +0000
Message-ID: <322588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322588
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've been trying to run a deploy to Digital Ocean so I followed [this article](https://justinas.org/nixos-in-the-cloud-step-by-step-part-1) but it failed for me while generating a DigitalOcean NixOS image.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create the file `image.nix` as described in the article.
2. Run `nix-build ./image.nix` from the folder containing the file created in step (1).

### Expected behavior
`nix-build ./image.nix` executes without any errors and produces an image file.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/10075099/5d9c7c81-4582-4257-aa35-f4ed878a852c)

### Additional context
My personal NixOS configuration: https://github.com/bratfizyk/dotFiles

### Notify maintainers
I was asked to report this issue by @aanderse 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.94, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322588
