From: "nodupe" <nodupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] (filebot)(refactor)(native libmediainfo fix)
Date: Fri, 30 May 2025 17:12:27 +0000
Message-ID: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updated installPhase shell script to include when possible native libmediainfo.

I've came up with this solution for a bug I've opened:

https://github.com/NixOS/nixpkgs/issues/368637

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
GitHub: https://github.com/NixOS/nixpkgs/pull/412423
base-commit: ab9b79919e4d567b215250b6610227d6d6deb117
