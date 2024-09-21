From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emiluaPlugins: introduce botan and secp256k1
Date: Sat, 21 Sep 2024 21:06:11 +0000
Message-ID: <342594.rc1769654106@nixpkgs.nixlore.dev>
In-Reply-To: <342594.rc1769643434@nixpkgs.nixlore.dev>
References: <342594@nixpkgs.nixlore.dev> <342594.rc1769643434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342594#discussion_r1769654106
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
> @@ -11,4 +11,10 @@ emilua:
>    beast = self.callPackage ../development/emilua-plugins/beast { };
>    qt5 = self.callPackage ../development/emilua-plugins/qt5 { };
>    qt6 = self.callPackage ../development/emilua-plugins/qt6 { };
> +  botan = self.callPackage ../development/emilua-plugins/botan {

Fixed.
