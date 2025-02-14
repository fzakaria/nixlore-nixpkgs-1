From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small flatpak fixes
Date: Fri, 14 Feb 2025 11:38:04 +0000
Message-ID: <381532.rc1956008758@nixpkgs.nixlore.dev>
In-Reply-To: <381532.rc1953321743@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev> <381532.rc1953321743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532#discussion_r1956008758
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -74,10 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
>        "out"
>        "dev"
>      ]
> -    ++ lib.optionals (withDocbookDocs || withGtkDoc) [
> -      "devdoc"
> +    ++ lib.optionals withDocbookDocs [

Squashed them.
