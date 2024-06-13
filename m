From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxhash: pkgConfigModules, drop flags
Date: Thu, 13 Jun 2024 06:12:48 +0000
Message-ID: <298392.rc1637604946@nixpkgs.nixlore.dev>
In-Reply-To: <298392.rc1628287927@nixpkgs.nixlore.dev>
References: <298392@nixpkgs.nixlore.dev> <298392.rc1628287927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298392#discussion_r1637604946
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -4,14 +4,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Cyan4973";
>      repo = "xxHash";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-kofPs01jb189LUjYHHt+KxDifZQWl0Hm779711mvWtI=";
>    };

That's a fair point. I took that part out.
