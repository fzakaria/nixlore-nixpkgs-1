From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/gnome: update Qt package example
Date: Sat, 19 Oct 2024 03:30:39 +0000
Message-ID: <348646.rc1807175596@nixpkgs.nixlore.dev>
In-Reply-To: <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
References: <348646@nixpkgs.nixlore.dev> <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348646#discussion_r1807175596
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -184,21 +184,26 @@ python3.pkgs.buildPythonApplication {
> [...]
> -mkDerivation {
> +stdenv.mkDerivation {
>    pname = "calibre";
>    version = "3.47.0";
>  
>    nativeBuildInputs = [
>      wrapGAppsHook3
> +    qt5.wrapQtAppsHook

Maybe use qt6 nowadays?
