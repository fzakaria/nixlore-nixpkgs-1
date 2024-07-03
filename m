From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript-language-server: use fetchYarnDeps
Date: Wed, 03 Jul 2024 14:57:40 +0000
Message-ID: <291918.rc1664341893@nixpkgs.nixlore.dev>
In-Reply-To: <291918.rc1508239245@nixpkgs.nixlore.dev>
References: <291918@nixpkgs.nixlore.dev> <291918.rc1508239245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291918#discussion_r1664341893
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/typescript-language-server/typescript-language-server/releases/tag/v${finalAttrs.version}";
> +    description = "Language Server Protocol implementation for TypeScript using tsserver";
> +    homepage = "https://github.com/typescript-language-server/typescript-language-server";
> +    license = with lib.licenses; [ asl20 mit ];
> +    mainProgram = "typescript-language-server";
> +    maintainers = with lib.maintainers; [ malo ];

Sure, add me
