From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Thu, 19 Dec 2024 01:59:10 +0000
Message-ID: <356864.rc1891037094@nixpkgs.nixlore.dev>
In-Reply-To: <356864.rc1890220522@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.rc1890220522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1891037094
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
> @@ -1,32 +1,5 @@
> [...]
> -    mainProgram = "up";
> -  };
> -}
> +{
> +  callPackage,
> +  version-channel ? "stable",
> +}:
> +callPackage ./package-common.nix { inherit version-channel; }

Nice one. Done 👍
