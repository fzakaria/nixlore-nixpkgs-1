From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 21:40:11 +0000
Message-ID: <305004.c2067315406@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2067315406
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> users should not to have to know how `flake` option works under the hood

Okay, then put another way: this is more consistent with how paths vs strings are treated in general; paths can be copied to the store, path strings aren't. `environment.etc` is another example of this.

If you want to _discourage_ or _disallow_ store paths then IMO using a warning/assertion makes more sense than silently behaving differently.
