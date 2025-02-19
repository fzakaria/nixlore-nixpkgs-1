From: "szkiba" <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xk6: init at 0.14.3
Date: Wed, 19 Feb 2025 18:07:51 +0000
Message-ID: <383434.rc1962153027@nixpkgs.nixlore.dev>
In-Reply-To: <383434.patch.e84afc195e8c@nixpkgs.nixlore.dev>
References: <383434@nixpkgs.nixlore.dev> <383434.patch.e84afc195e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383434#discussion_r1962153027
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-pxiZelbAEEtibNdpEuRplPFtJ61YicoiAnAs8oaX6IA=";
> +  };
> +
> +  subPackages = [ "./" ];
> +
> +  sourceRoot = "${src.name}/cmd/xk6";
> +
> +  vendorHash = null;

I understood from the documentation that if the go project uses vendoring then it should be set to null.
