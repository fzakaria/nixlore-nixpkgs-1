From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-bg: add FHS substitutes and upstream patch
Date: Sun, 13 Apr 2025 09:43:14 +0000
Message-ID: <398312.rc2041086754@nixpkgs.nixlore.dev>
In-Reply-To: <398312.patch.4a116543a3de@nixpkgs.nixlore.dev>
References: <398312@nixpkgs.nixlore.dev> <398312.patch.4a116543a3de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398312#discussion_r2041086754
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -21,6 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-4b4laUXTnAbdngLVh8/dD144m9QrGReSEjRZoNR6Iks=";
>    };
>  
> +  patches = [
> +  ];

`patches` addition in the first commit shouldn't be there — it should be introduced in the second commit.
