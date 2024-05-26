From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos: Replace custom cfg format handling with `pkgs.formats`
Date: Sun, 26 May 2024 20:00:31 +0000
Message-ID: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Replaced custom serializers and types with those from `pkgs.formats`, in the following NixOS modules:
- [x] athens
- [x] influxdb
- [x] ncdns
- [x] promtail
- [x] traefik

This is far from exhaustive, but I figured I could get the ball rolling, so to speak.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests):
    - [x] influxdb, influxdb2
    - [x] loki (exercises the `services.promtail`)
    - [x] ncdns
    - [x] traefik
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314933
base-commit: cc5d4970cf079d69c82c3945919d24764d8e93d1
