From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jo: cleaning
Date: Sun, 18 May 2025 06:20:22 +0000
Message-ID: <408071.rc2094396480@nixpkgs.nixlore.dev>
In-Reply-To: <408071.rc2094206290@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev> <408071.rc2094206290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071#discussion_r2094396480
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
> @@ -5,33 +5,48 @@
> [...]
>      owner = "jpmens";
>      repo = "jo";
> -    rev = version;
> +    tag = finalAttrs.version;
>      sha256 = "sha256-1q4/RpxfoAdtY3m8bBuj7bhD17V+4dYo3Vb8zMbI1YU=";
>    };
>  
> -  enableParallelBuilding = true;

the default value is true, so we needn't add this.
