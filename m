From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server: init at 0.2.2
Date: Wed, 25 Jun 2025 07:09:50 +0000
Message-ID: <414579.rc2165967445@nixpkgs.nixlore.dev>
In-Reply-To: <414579.patch.258051955b50@nixpkgs.nixlore.dev>
References: <414579@nixpkgs.nixlore.dev> <414579.patch.258051955b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414579#discussion_r2165967445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "terraform-mcp-server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HYiA0Mfp87czQShiXbS+y20yQzxTn0+hfM0M1kLFZFM=";
> +  };
> +
> +  doCheck = false;

please document why this is disabled
