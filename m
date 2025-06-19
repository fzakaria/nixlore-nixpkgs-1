From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 08:04:31 +0000
Message-ID: <417475.rc2156402437@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2155422264@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2155422264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2156402437
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
> [...]
> +      various widget types provided by GTK in a single window allowing to see
> +      the visual effect of the applied theme.
>      '';
> -    homepage = "https://github.com/valr/awf";
> -    license = licenses.gpl3;
> +    homepage = "https://github.com/luigifab/awf-extended";
> +    license = licenses.gpl3Plus;
>      platforms = platforms.all;

yes, I have never tested it with another platform
