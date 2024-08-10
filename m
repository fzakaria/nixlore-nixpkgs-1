From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Sat, 10 Aug 2024 14:39:20 +0000
Message-ID: <332586.rc1712656941@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704711140@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704711140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1712656941
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I will not complain about  such a minor, cosmetic thing.

However I should  say it is mostly unneeded because:

- The all-packages file will never be in alphabetic order, since we have no way of enforcing order in such a huge file given the truckload of merges and rebases happening in parallel

- [RFC 140](https://github.com/NixOS/rfcs/pull/140) will make this file obsolete - or at least legacy.
  - Especially the enforcement for future packages: https://github.com/NixOS/nixpkgs/pull/275539
  - Especially the mass migration: https://github.com/NixOS/nixpkgs/pull/211832
