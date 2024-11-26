From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Tue, 26 Nov 2024 22:05:35 +0000
Message-ID: <347275.c2502028892@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-2502028892
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu Thanks, I am aware and looking forward to that! 

But it's not done yet and the shell-specific changes to nixos-rebuild.sh itself are quite minimal, the most complex thing was to support everything with flakes/files/attributes - but that logic should easily be movable to python when the time comes. Module options, adapted image modules and manual changes will stay the same
