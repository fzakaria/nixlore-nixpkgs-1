From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions: clean up old libxml compat patches
Date: Sun, 29 Sep 2024 08:00:14 +0000
Message-ID: <345241.c2381250360@nixpkgs.nixlore.dev>
In-Reply-To: <345241@nixpkgs.nixlore.dev>
References: <345241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345241#issuecomment-2381250360
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, these boundaries were made to support building older versions of PHP (not necessarily the latest tag).

This has been helpful in projects like https://github.com/loophp/php-src-nix/ which aims at making sure that all the versions of PHP can be compiled with Nix.
