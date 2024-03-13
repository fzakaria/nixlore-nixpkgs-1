From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networkmanager-sstp:_unstable-2023-03-09_?= =?utf-8?q?=E2=86=92_1.3.2?=
Date: Wed, 13 Mar 2024 09:41:40 +0000
Message-ID: <295449.rc1522873890@nixpkgs.nixlore.dev>
In-Reply-To: <295449.patch.23873a9eabf2@nixpkgs.nixlore.dev>
References: <295449@nixpkgs.nixlore.dev> <295449.patch.23873a9eabf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295449#discussion_r1522873890
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/sstp/default.nix b/pkgs/tools/networking/networkmanager/sstp/default.nix
> @@ -20,15 +20,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "NetworkManager-sstp";
> -  version = "unstable-2023-03-09";
> +  version = "1.3.2";

That version looks older though – according to [NEWS](https://gitlab.gnome.org/GNOME/network-manager-sstp/-/blob/b42de8fbaf21ab6b9a4169aede6bda548490d154/NEWS#L1), it was released on 2022-11-27.
