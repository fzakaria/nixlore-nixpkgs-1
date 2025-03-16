From: "nikolaiser" <nikolaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-language-scala: init at 0.3.2
Date: Sun, 16 Mar 2025 16:16:22 +0000
Message-ID: <390358.rc1997653754@nixpkgs.nixlore.dev>
In-Reply-To: <390358.rc1997630561@nixpkgs.nixlore.dev>
References: <390358@nixpkgs.nixlore.dev> <390358.rc1997630561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390358#discussion_r1997653754
X-GitHub-Login: nikolaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-scala.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-scala.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-ZOWC8S4OP2URfrzeegMmrJ9yC5xwCuC1cdEtBEsaCdk=";
> +  };
> +
> +  sourceRoot = "source/language-plugin/pulumi-language-scala";
> +  vendorHash = "sha256-GGkHKLKtcx/uW9CvrFIFKr2sZD3Mx0RYQM3lI9HvMXY=";
> +
> +  postInstall = ''
> +    mv $out/bin/language-host $out/bin/${pname}

Thanks. Done
