From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:20:39 +0000
Message-ID: <411780.rc2112679670@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.555823a2159f@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.555823a2159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112679670
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
> @@ -0,0 +1,25 @@
> +{

There's frankly no reason why this should be in by-name and visible to everyone. The derivation should be located in or near the module since by itself it scantly makes sense. The patch could be entirely eliminated too that way, since then you're just making a wrapper
