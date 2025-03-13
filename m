From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Thu, 13 Mar 2025 19:40:40 +0000
Message-ID: <388285.c2722506422@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285#issuecomment-2722506422
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @bmillwood @RTUnreal @YellowOnion @lukegb

Do you think the changes here look good? Or even something we would like to have in nixpkgs?

I just became aware of https://github.com/YellowOnion/factorio-mods-nix and that this is the repo one is supposed to use with the current setup. I don't think this is going to work in the long run as not every mod is compatible with the latest version of every other mod. Hence we need to actually run a dependency resolution algorithm like proposed here.

Ps. Sorry if I pinged the wrong people; I tried to find people who have contributed to the factorio module.
