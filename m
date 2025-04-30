From: "1adept" <1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.22.0 -> 1.22.2
Date: Wed, 30 Apr 2025 22:50:44 +0000
Message-ID: <403074.rc2069607485@nixpkgs.nixlore.dev>
In-Reply-To: <403074.rc2069393462@nixpkgs.nixlore.dev>
References: <403074@nixpkgs.nixlore.dev> <403074.rc2069393462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403074#discussion_r2069607485
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -200,6 +202,7 @@ stdenv.mkDerivation {
>      "themes"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

Thank you. Works as advertised \
(I modified both hashes, updated again and both hashes were "reset" to their previous values)

Can you please have another look?
