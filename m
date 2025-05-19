From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Mon, 19 May 2025 07:31:45 +0000
Message-ID: <401751.rc2095035418@nixpkgs.nixlore.dev>
In-Reply-To: <401751.patch.a1738af3b2b8@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev> <401751.patch.a1738af3b2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#discussion_r2095035418
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/minimal.nix b/nixos/modules/minimal.nix
> @@ -0,0 +1,205 @@
> +/*
> +  This is a minimal list of nixos modules.

"a minimal" is still contradictory, unless we have multiple minimal sets of the same size. I don't believe that's the case.

I'd go with something less absolute and more vague like "core" or "sea level" or something, for the name.
