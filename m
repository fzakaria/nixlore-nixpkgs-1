From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeApplications.koi: init at 0.3.1
Date: Sat, 21 Sep 2024 09:20:40 +0000
Message-ID: <343462.rc1769517600@nixpkgs.nixlore.dev>
In-Reply-To: <343462.patch.a4a742b6b6b6@nixpkgs.nixlore.dev>
References: <343462@nixpkgs.nixlore.dev> <343462.patch.a4a742b6b6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343462#discussion_r1769517600
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  kwidgetsaddons,
> +  wrapQtAppsHook,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "koi";
> +  version = "0.3.1";
> +
> +  meta = with lib; {

The convention is to put meta last, generally
