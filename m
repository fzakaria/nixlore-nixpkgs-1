From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-json: unstable-2023-09-21 -> unstable-2023-03-13
Date: Tue, 05 Dec 2023 10:32:39 +0000
Message-ID: <272136.rc1415324591@nixpkgs.nixlore.dev>
In-Reply-To: <272136.rc1415004097@nixpkgs.nixlore.dev>
References: <272136@nixpkgs.nixlore.dev> <272136.rc1415004097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272136#discussion_r1415324591
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-json/default.nix b/pkgs/development/hare-third-party/hare-json/default.nix
> @@ -13,18 +13,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    makeFlagsArray+=(
> -      PREFIX="${builtins.placeholder "out"}"
> -    )
> -
> -    runHook postConfigure
> -  '';
> +  makeFlags = [
> +    "HARECACHE=.cache"

Done it.
