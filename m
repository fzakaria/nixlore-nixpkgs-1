From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Thu, 17 Jul 2025 01:27:42 +0000
Message-ID: <385465.rc2211945996@nixpkgs.nixlore.dev>
In-Reply-To: <385465.rc2209577470@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev> <385465.rc2209577470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#discussion_r2211945996
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
> @@ -12,15 +13,15 @@ buildGoModule rec {
> [...]
> -    sha256 = "sha256-Pk7C8CzhRB1XRkqHPECIeaFSwWEWZqJ4sTONTEiqZvg=";
> +    tag = "atlascli/v${version}";
> +    hash = "sha256-Pk7C8CzhRB1XRkqHPECIeaFSwWEWZqJ4sTONTEiqZvg=";
>    };
>  
> +  vendorHash = "sha256-4qkB2PdMiMtyxdHodwR+w9Lbt1JaT1/wUS+h23ajDD4=";
> +
>    nativeBuildInputs = [ installShellFiles ];

don't think so, usually only done where used but not on the input itself.
