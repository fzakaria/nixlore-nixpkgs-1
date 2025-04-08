From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add contents setting to googleComputeImage
Date: Tue, 08 Apr 2025 09:54:29 +0000
Message-ID: <393749.rc2032832689@nixpkgs.nixlore.dev>
In-Reply-To: <393749.rc2032521195@nixpkgs.nixlore.dev>
References: <393749@nixpkgs.nixlore.dev> <393749.rc2032521195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393749#discussion_r2032832689
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -56,6 +56,22 @@ in
> [...]
>        '';
>      };
> +
> +    virtualisation.googleComputeImage.contents = mkOption {
> +      type = with types; listOf attrs;
> +      default = [ ];
> +      description = ''
> +        The files and directories to be placed in the target file system.

Does the example added in https://github.com/NixOS/nixpkgs/compare/ad360d0ebe80720532af34f2930245c0d186f6e3..8d42a96ae840c681548865f89b179f7ee9d62c39 look good to you?
