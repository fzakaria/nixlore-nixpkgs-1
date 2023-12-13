From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Wed, 13 Dec 2023 22:00:20 +0000
Message-ID: <273219.rc1425929658@nixpkgs.nixlore.dev>
In-Reply-To: <273219.rc1425873626@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.rc1425873626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1425929658
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxclocker-plugins/package.nix b/pkgs/by-name/tu/tuxclocker-plugins/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit (tuxclocker) src version meta BOOST_INCLUDEDIR BOOST_LIBRARYDIR;
> +
> +  pname = "tuxclocker-plugins";
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git

Same here, though the result is actually not needed when building the plugins. Alternative would be to patch it
