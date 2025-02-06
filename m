From: "HerringtonDarkholme" <HerringtonDarkholme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.33.1 -> 0.34.3
Date: Thu, 06 Feb 2025 15:37:57 +0000
Message-ID: <378217.rc1944948048@nixpkgs.nixlore.dev>
In-Reply-To: <378217.patch.37b69d35c715@nixpkgs.nixlore.dev>
References: <378217@nixpkgs.nixlore.dev> <378217.patch.37b69d35c715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378217#discussion_r1944948048
X-GitHub-Login: HerringtonDarkholme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -52,21 +47,6 @@ rustPlatform.buildRustPackage rec {
>      ''
>    );
>  
> -  checkFlags =

Thank you so much for cleaning up test flags!
