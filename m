From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Thu, 02 Jan 2025 04:51:41 +0000
Message-ID: <369415.rc1900538388@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1900491699@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1900491699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900538388
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -56,6 +57,7 @@ rustPlatform.buildRustPackage rec {
>      };
>  
>      updateScript = nix-update-script { };
> +    plugins = dprint-plugins;

it is an alias for `dprint-plugins`, but I removed it for now.

I am fine with having just a `dprint-plugins`, it is not really needed to make `dprint.plugins` work tbh.
