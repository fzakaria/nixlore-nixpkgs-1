From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixd: 2.1.2 -> 2.2.0
Date: Sun, 26 May 2024 03:41:31 +0000
Message-ID: <314596.c2132050481@nixpkgs.nixlore.dev>
In-Reply-To: <314596@nixpkgs.nixlore.dev>
References: <314596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314596#issuecomment-2132050481
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> separate packages

Separate packages, there are existing derivation files in each nixd src directory.

For example, libnixf:

https://github.com/nix-community/nixd/blob/main/libnixf/default.nix

And nixd itself can be built with

https://github.com/nix-community/nixd/blob/main/nixd/default.nix
