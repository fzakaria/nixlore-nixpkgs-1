From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbpf: 1.4.1 -> 1.4.2
Date: Sat, 11 May 2024 09:37:34 +0000
Message-ID: <310801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310801
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Another minor update: https://github.com/libbpf/libbpf/releases/tag/v1.4.2

Since we have libbpf 1.4.0 -> 1.4.1 in staging it makes sense to get this in too before the staging merge to avoid rebuilding half the world immediately (I guess?)

cc @thoughtpolice @vcunat @saschagrunert

## Things done

- [x] I've checked libbpf/bcc/bftrace/pahole build on master/x86_64 with this update (nowhere enough of cpu to try staging)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310801
base-commit: 6870cfde69f773fe790ba414f0c0daa651f94346
