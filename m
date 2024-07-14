From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 14 Jul 2024 18:05:12 +0000
Message-ID: <326272.rc1677179948@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1677125092@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1677125092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1677179948
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +let
> +  version = "5.12.018";
> +
> +  unpacked = stdenv.mkDerivation {
> +    pname = "libfprint-2-tod1-broadcom-unpacked";
> +    inherit version;
> +
> +    src = fetchzip {

Good point, thanks!
