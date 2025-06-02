From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rename and improve luanti/minetest module
Date: Mon, 02 Jun 2025 19:33:01 +0000
Message-ID: <400372.c2932174670@nixpkgs.nixlore.dev>
In-Reply-To: <400372@nixpkgs.nixlore.dev>
References: <400372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400372#issuecomment-2932174670
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a local module that allows you to define mods, textures and games as part of the config and then have them moved into place automatically. I'll adapt it to the changes here and open a PR once this has been merged.

That sounds really cool! There is a flake doing something similar already: https://github.com/lomenzel/nix-luanti, honestly it was kinda that flake that demotivated me from finishing this PR bc it's much better implemented and with more features ahaha. Altho they're using the new pipe operator witch I'm not sure is allowed in nixpkgs yet, I think this PR should probably be just the name change to luanti and down the line we'd strive to get declarative configuration like you described (I'm in exams season, so if someone wants to go ahead, I'll only have time to properly do any changes and test them in the summer, as I've never even contributed to nixpkgs myself)
