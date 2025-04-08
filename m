From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Tue, 08 Apr 2025 08:17:18 +0000
Message-ID: <393952.rc2032655935@nixpkgs.nixlore.dev>
In-Reply-To: <393952.rc2029813236@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.rc2029813236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2032655935
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -47,14 +50,22 @@ stdenv.mkDerivation {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Novel multimodal search and retrieval engine";
>      homepage = "https://github.com/re-Isearch/";
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.astro ];
> +    license = lib.licenses.asl20;

No worries. Life happens.
