From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbsd.fsck: init
Date: Tue, 07 Jan 2025 22:40:42 +0000
Message-ID: <371707.c2576363936@nixpkgs.nixlore.dev>
In-Reply-To: <371707@nixpkgs.nixlore.dev>
References: <371707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371707#issuecomment-2576363936
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to test this commit in isolation you will probably want to boot a stock openbsd image and copy the nix store contents manually, as the nix cross compiled for openbsd also requires some silly branches last I checked.
