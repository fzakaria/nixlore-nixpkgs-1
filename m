From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: 0.6.0 -> 0.7.0
Date: Sat, 07 Jun 2025 09:26:52 +0000
Message-ID: <414590.rc2133684093@nixpkgs.nixlore.dev>
In-Reply-To: <414590.rc2133033171@nixpkgs.nixlore.dev>
References: <414590@nixpkgs.nixlore.dev> <414590.rc2133033171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414590#discussion_r2133684093
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
> @@ -7,20 +7,20 @@
> [...]
>      repo = "air";
>      tag = finalAttrs.version;
> -    hash = "sha256-32/wdz4CFYM/PFVSQiqYErXGHHn2KJyreiQq48vQryY=";
> +    hash = "sha256-jFOhTol5e3TcU217HgcCKutydTePmc5/viilgiJqpqE=";
>    };
>  
>    # Remove duplicate entries from cargo lock
>    cargoPatches = [ ./cargo-lock.patch ];

This is necessary until https://github.com/NixOS/nixpkgs/pull/387337 is merged.
