From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] posting: add fullmetalsheep to maintainers
Date: Thu, 15 May 2025 20:10:47 +0000
Message-ID: <407449.rc2091889670@nixpkgs.nixlore.dev>
In-Reply-To: <407449.patch.962998a86bc0@nixpkgs.nixlore.dev>
References: <407449@nixpkgs.nixlore.dev> <407449.patch.962998a86bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407449#discussion_r2091889670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -55,7 +55,7 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://posting.sh/";
>      changelog = "https://github.com/darrenburns/posting/releases/tag/${version}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ jorikvanveen ];
> +    maintainers = with lib.maintainers; [ jorikvanveen fullmetalsheep ];

format
