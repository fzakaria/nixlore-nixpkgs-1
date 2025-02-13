From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: v0.23.1 -> v0.24.0
Date: Thu, 13 Feb 2025 23:37:20 +0000
Message-ID: <381784.rc1955353337@nixpkgs.nixlore.dev>
In-Reply-To: <381784.patch.0080181fc63c@nixpkgs.nixlore.dev>
References: <381784@nixpkgs.nixlore.dev> <381784.patch.0080181fc63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381784#discussion_r1955353337
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -199,13 +167,13 @@ rustPlatform.buildRustPackage {
> [...]
>      homepage = "https://github.com/TabbyML/tabby";
>      changelog = "https://github.com/TabbyML/tabby/releases/tag/v${version}";
>      description = "Self-hosted AI coding assistant";
>      mainProgram = "tabby";
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.ghthor ];
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.ghthor ];

separate commit
