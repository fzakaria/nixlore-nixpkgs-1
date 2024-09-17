From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Tue, 17 Sep 2024 19:05:34 +0000
Message-ID: <331150.c2356687541@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2356687541
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where should this kinda thing be documented? Is `meta.longDescription` appropriate for this? Presumably wiki articles are also a good place for less formal documentation 🤔

I honestly have no idea, maybe someone else with more knowledge can tell you.

I'd go with the NixOS Wiki personally because I don't usually read `longDescription` (since it's folded by default in search.nixos.org), it's easier to find when google searching and we might end up with migration steps for every single version if these aren't specific to only this version.
