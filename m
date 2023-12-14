From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwacom: 2.8.0 -> 2.9.0
Date: Thu, 14 Dec 2023 10:33:13 +0000
Message-ID: <274104.rc1426537498@nixpkgs.nixlore.dev>
In-Reply-To: <274104.patch.ad98277a9480@nixpkgs.nixlore.dev>
References: <274104@nixpkgs.nixlore.dev> <274104.patch.ad98277a9480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274104#discussion_r1426537498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -38,7 +40,9 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      glib
>      udev
> +    libevdev
>      libgudev
> +    libxml2

This appears to only be used for tests?
