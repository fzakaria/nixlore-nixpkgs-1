From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new-lg4ff: 0.4.0 -> 0-unstable-2024-11-25
Date: Sat, 30 Nov 2024 11:33:51 +0000
Message-ID: <360385.c2508931221@nixpkgs.nixlore.dev>
In-Reply-To: <360385@nixpkgs.nixlore.dev>
References: <360385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360385#issuecomment-2508931221
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixes the compile error building it with: `nix-build -A linuxPackageslinux_latest.new-lg4ff`.
I also tested it by manually adding the module with `insmod`. it works 👍
