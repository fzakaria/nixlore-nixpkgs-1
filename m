From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Thu, 25 Apr 2024 13:32:10 +0000
Message-ID: <306534.rc1579477868@nixpkgs.nixlore.dev>
In-Reply-To: <306534.rc1578641274@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.rc1578641274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1579477868
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fcitx5-fluent";
> +  version = "2024-03-30";

I think the new scheme is `0.4.0-unstable-2024-03-30`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
