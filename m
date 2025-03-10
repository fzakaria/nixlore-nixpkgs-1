From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginxModules.zip: init
Date: Mon, 10 Mar 2025 08:45:20 +0000
Message-ID: <388627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388627
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streaming ZIP archiver for nginx.

https://github.com/evanmiller/mod_zip

Build fails on darwin, but neither `meta.platforms`, nor `meta.broken` had any effect in `nginxModules`.

@DutchGerman

## Things done
```
nix-build -E 'with import ./. { system = "<system>"; }; nginx.override { modules = [ nginxModules.zip ]; }'
```
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin :x:
  - [ ] aarch64-darwin :x:
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388627
base-commit: e12c2fdeaa71a11a726a1e6b53f5773727b64fc0
