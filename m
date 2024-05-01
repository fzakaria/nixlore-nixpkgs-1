From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpaperd: 0.3.0 -> 1.0.1 & mv to by-name
Date: Wed, 01 May 2024 12:58:21 +0000
Message-ID: <306417.rc1586266910@nixpkgs.nixlore.dev>
In-Reply-To: <306417.rc1580513220@nixpkgs.nixlore.dev>
References: <306417@nixpkgs.nixlore.dev> <306417.rc1580513220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306417#discussion_r1586266910
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
> @@ -1,35 +1,27 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "wpaperd";
> -  version = "0.3.0";
> +  version = "1.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "danyspin97";
>      repo = pname;

See https://github.com/NixOS/nixpkgs/issues/277994
