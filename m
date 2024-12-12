From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relnotes: init at 0.1.2
Date: Thu, 12 Dec 2024 21:31:54 +0000
Message-ID: <277438.rc1882914075@nixpkgs.nixlore.dev>
In-Reply-To: <277438.rc1882911886@nixpkgs.nixlore.dev>
References: <277438@nixpkgs.nixlore.dev> <277438.rc1882911886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277438#discussion_r1882914075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relnotes/package.nix b/pkgs/by-name/re/relnotes/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    changelog = "https://github.com/EmbarkStudios/relnotes/blob/${src.rev}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    mainProgram = "relnotes";
> +    maintainers = with lib.maintainers; [ david-r-cox ];
> +    platforms = lib.platforms.darwin;

I see https://github.com/NixOS/nixpkgs/pull/277438#issuecomment-1905018511, so maybe make the platforms unix and mark the package as broken for linux instead?
