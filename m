From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Thu, 03 Apr 2025 11:29:55 +0000
Message-ID: <393952.rc2026806730@nixpkgs.nixlore.dev>
In-Reply-To: <393952.rc2024520658@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.rc2024520658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2026806730
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -7,14 +7,14 @@
>    libnsl,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttr: {
>    pname = "re-Isearch";
> -  version = "unstable-2022-03-24";
> +  version = "unstable-2025-03-16";

Just asking,
Why are we adding that?
I dont think that changes anything?
