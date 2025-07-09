From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 15:56:29 +0000
Message-ID: <413422.c3053179660@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3053179660
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would considder the apps that are enabled should not be count to the state but config. and this makes it definde in the nix way possible to it's boundarys ...

if we stricktly follow your suggestion we must also remove the `extraAppsEnable` option.

for the maintinance burden ... I think the bash code is now quite clean ... if desired i also would rewrite it into python if type savety is your concern.

as for maintinance burden If the other nextcloud maintainers dont object i could also be added to that list to carry _the burden_
