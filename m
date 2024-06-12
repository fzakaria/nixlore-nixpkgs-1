From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: 1.9.1 -> 1.9.2
Date: Wed, 12 Jun 2024 13:54:12 +0000
Message-ID: <319311.rc1636509269@nixpkgs.nixlore.dev>
In-Reply-To: <319311.rc1636446276@nixpkgs.nixlore.dev>
References: <319311@nixpkgs.nixlore.dev> <319311.rc1636446276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319311#discussion_r1636509269
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
> @@ -33,13 +33,13 @@ lib.checkListOfEnum "where-is-my-sddm-theme: variant" validVariants variants
> [...]
> +  version = "1.9.2";
>  
>    src = fetchFromGitHub {
>      owner = "stepanzubkov";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-o9SpzSmHygHix3BUaMQRwLvgy2BdDsBXmiLDU+9u/6Q=";
> +    repo = "where-is-my-sddm-theme";

> The style convention is to use nixfmt-rfc-style now (see RFC 0166), but I personally enforce it only on new files to avoid dealing with a huge diff.

This was already formatted using `nixfmt-rfc-style`. When I said code style, I meant code patterns, not formatting style.

> What did Gaetan is fine, I don't think we should spend more time discussing these details.

I'm not saying it's bad, it just didn't make sense. And if he wants to fix `antipatterns', he should go all the way and remove `rec` as well. I'm not against all these changes.
