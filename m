From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clusterlint: init at 0.12.0
Date: Fri, 04 Jul 2025 08:21:49 +0000
Message-ID: <421462.rc2184713220@nixpkgs.nixlore.dev>
In-Reply-To: <421462.patch.f7ecabbb6690@nixpkgs.nixlore.dev>
References: <421462@nixpkgs.nixlore.dev> <421462.patch.f7ecabbb6690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421462#discussion_r2184713220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clusterlint/package.nix b/pkgs/by-name/cl/clusterlint/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "digitalocean";
> +    repo = "clusterlint";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-R6Dm7raIYxpulVtadU5AsSwCd5waOBOJRdD3o2vgGM4=";
> +  };
> +
> +  vendorHash = null;
> +

Override version: https://github.com/digitalocean/clusterlint/blob/f8280ec625b978747868d6e21b43a68f602ffad3/Dockerfile#L17
And https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
