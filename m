From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spicedb: Set version flag
Date: Tue, 18 Jun 2024 10:00:21 +0000
Message-ID: <320739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320739
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Set version flag according to [spicedb goreleaser](https://github.com/authzed/spicedb/blob/main/.goreleaser.yml)
Before:
```
$ spicedb version
spicedb (devel)

$ zed version
zed (devel)
```
After:
```
$ spicedb version
spicedb v1.33.0

$ zed version
zed v0.18.1
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320739
base-commit: 5c65f9166181c321f2c940e0b39ef628d178e655
