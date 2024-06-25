From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2024-06-25
Date: Tue, 25 Jun 2024 06:41:27 +0000
Message-ID: <322324.rc1652078248@nixpkgs.nixlore.dev>
In-Reply-To: <322324.patch.5e80a8b3dbcf@nixpkgs.nixlore.dev>
References: <322324@nixpkgs.nixlore.dev> <322324.patch.5e80a8b3dbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322324#discussion_r1652078248
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/openvpn/default.nix b/pkgs/tools/networking/networkmanager/openvpn/default.nix
> @@ -21,11 +21,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "NetworkManager-openvpn";
> -  version = "1.10.2";

This requires NM 1.48.2. https://github.com/NixOS/nixpkgs/pull/321585#issuecomment-2183462987
