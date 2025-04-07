From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add contents setting to googleComputeImage
Date: Mon, 07 Apr 2025 17:21:12 +0000
Message-ID: <393749.rc2031682842@nixpkgs.nixlore.dev>
In-Reply-To: <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
References: <393749@nixpkgs.nixlore.dev> <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393749#discussion_r2031682842
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -56,6 +56,21 @@ in
>          GZIP compression level of the resulting disk image (1-9).
>        '';
>      };
> +
> +    virtualisation.googleComputeImage.contents = mkOption {
> +      default = [ ];

So this option expects a list of paths? Then please explicitly specify that here.
