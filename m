From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Merge_request:_vmagent_=E2=86=92_victoriametrics?=
Date: Tue, 23 Apr 2024 10:36:33 +0000
Message-ID: <306253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306253
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Initially, I opened this issue to get _vmagent_ removed in favour of _victoriametrics_.
Instead, we propose that _vmagent_ be based on the _victoriametrics_ package.

---

## Original issue description for reference

The _[vmagent](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/servers/monitoring/vmagent/default.nix)_ package provides a subset of the programs provided by the _[victoriametrics](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/by-name/vi/victoriametrics/package.nix)_ package.
This package should be removed (and aliased to _victoriametrics_).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306253
