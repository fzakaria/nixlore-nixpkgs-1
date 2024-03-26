From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 26 Mar 2024 22:00:00 +0000
Message-ID: <284551.rc1540159904@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.5b49672af448@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.5b49672af448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540159904
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/docs.nix b/lib/tests/modules/docs.nix
> @@ -0,0 +1,46 @@
> [...]
> +    length
> +    mkOption
> +    types
> +  ;
> +
> +  # Don't do this in real code, as this relies on builtins.currentSystem, and
> +  # it reinvokes Nixpkgs, which is somewhat costly. Get your pkgs somewhere else.
> +  # pkgs = import ../../.. { };

Seems like that's not needed after all.
