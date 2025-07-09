From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] choose-gui: 1.3.1 -> 1.5.0
Date: Wed, 09 Jul 2025 05:18:50 +0000
Message-ID: <423701.rc2194038525@nixpkgs.nixlore.dev>
In-Reply-To: <423701.patch.49efc394218f@nixpkgs.nixlore.dev>
References: <423701@nixpkgs.nixlore.dev> <423701.patch.49efc394218f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423701#discussion_r2194038525
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -42,7 +42,10 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.mit;
>      platforms = lib.platforms.darwin;
>      changelog = "https://github.com/chipsenkbeil/choose/blob/${version}/CHANGELOG.md";
> -    maintainers = with lib.maintainers; [ heywoodlh ];
> +    maintainers = with lib.maintainers; [
> +      heywoodlh
> +      niksingh710
> +    ];

If you want to add yourself as a maintainer for that package, make it a separate commit (commit, not necessarily a PR)
