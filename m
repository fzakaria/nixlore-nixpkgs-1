From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diagon: init at 1.1.158
Date: Thu, 21 Mar 2024 15:25:43 +0000
Message-ID: <297736.rc1534138955@nixpkgs.nixlore.dev>
In-Reply-To: <297736.patch.f13454b488eb@nixpkgs.nixlore.dev>
References: <297736@nixpkgs.nixlore.dev> <297736.patch.f13454b488eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297736#discussion_r1534138955
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diagon/package.nix b/pkgs/by-name/di/diagon/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_JSON=${json}"
> +    "-DFETCHCONTENT_SOURCE_DIR_ANTLR=${antlr}"
> +    "-DFETCHCONTENT_SOURCE_DIR_KGT=${kgt}"
> +    "-DFETCHCONTENT_FULLY_DISCONNECTED=true"
> +  ];
> +
> +  meta = src.meta // {
> +    description = "An interactive interpreter that transforms markdown-style expression into an ascii-art representation.";

`description` should not include a period at the end.
