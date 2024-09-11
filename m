From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Wed, 11 Sep 2024 06:30:18 +0000
Message-ID: <324637.rc1753212479@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1666171283@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1666171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1753212479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  openssl,
> +  wayland,
> +  libxkbcommon,
> +  libGL,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "surfer";
> +  version = "v0.2.0";

Remember to edit commit message accordingly
