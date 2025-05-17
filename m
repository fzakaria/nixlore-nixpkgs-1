From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jo: cleaning
Date: Sat, 17 May 2025 20:47:02 +0000
Message-ID: <408071.rc2094206290@nixpkgs.nixlore.dev>
In-Reply-To: <408071.patch.e533a48e6772@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev> <408071.patch.e533a48e6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071#discussion_r2094206290
X-GitHub-Login: r-vdp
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

Is there a particular reason for this?
