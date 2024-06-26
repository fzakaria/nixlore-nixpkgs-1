From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Wed, 26 Jun 2024 12:33:21 +0000
Message-ID: <321649.rc1654733694@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1654326896@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1654326896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1654733694
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r hosts alternates $out

Nice and simple change, I like it! Would this be preferrable in the squashed commit, or as a separate commit. I was thinking within the squashed, but felt clarity would be a good idea
