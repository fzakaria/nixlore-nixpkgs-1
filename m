From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Thu, 12 Jun 2025 09:00:27 +0000
Message-ID: <416086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new function `lib.network.ipv6.mkEUI64Suffix` and created its alias in root: `lib.mkEUI64Suffix`.

This function can be useful in configuring IPv6 networking with Nix. It creates EUI-64 address suffix from 48-bit MAC address as described in docstring.

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416086
base-commit: 2e56e8bb944e4388b646e70e28cd7e60659c3b21
