From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deltachat-rpc-server: init at 1.136.3
Date: Thu, 28 Mar 2024 21:27:06 +0000
Message-ID: <299844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299844
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds deltachat-rpc-server package similar to deltachat-repl.
It is another binary provided by deltachat useful for bots that are built on top of RPC client.
Delta Chat Desktop also plans to use deltachat-rpc-server in the future
instead of building Delta Chat core as a nodejs module.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299844
base-commit: a231a7da7d1a20763d19d9bd6137d9b62bcca0cd
