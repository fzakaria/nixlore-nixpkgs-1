From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: 0.0.24 -> 0.0.25
Date: Wed, 13 Aug 2025 12:18:57 +0000
Message-ID: <420712.c3183635553@nixpkgs.nixlore.dev>
In-Reply-To: <420712@nixpkgs.nixlore.dev>
References: <420712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420712#issuecomment-3183635553
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for review & merge!

> Maybe we should start a nixos module for this?

There's already a module and (rather synthetic, but better than nothing) tests:

nixos/modules/services/misc/rmfakecloud.nix
nixos/tests/rmfakecloud.nix
