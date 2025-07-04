From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clusterlint: init at 0.12.0
Date: Fri, 04 Jul 2025 09:42:43 +0000
Message-ID: <421462.rc2184883353@nixpkgs.nixlore.dev>
In-Reply-To: <421462.rc2184713220@nixpkgs.nixlore.dev>
References: <421462@nixpkgs.nixlore.dev> <421462.rc2184713220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421462#discussion_r2184883353
X-GitHub-Login: jherland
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

Nice, I'm learning a lot about go builds.
