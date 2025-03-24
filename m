From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:13:19 +0000
Message-ID: <392471.c2746702407@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2746702407
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just wanted to double check on what we wanted to do with handling those overrides that might be unnecessary. Was going to either:
> 
> 1. Drop them completely and we try to fix nixvim asap
> 
> 2. Move them to the `luaPackagePlugins` file, until we know if they are safe to drop.

I'm hoping https://github.com/nix-community/nixvim/pull/3099 will fix the nixvim issue. I've tested it against e8d0b02af0958823c955aaab3c82b03f54411d91 and it _seems_ to be working.

EDIT: more thorough testing revealed it is _not_ working
