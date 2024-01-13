From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: fix build with `strictDeps = true;`
Date: Sat, 13 Jan 2024 21:22:17 +0000
Message-ID: <280712.rc1451608260@nixpkgs.nixlore.dev>
In-Reply-To: <280712.patch.43553e919263@nixpkgs.nixlore.dev>
References: <280712@nixpkgs.nixlore.dev> <280712.patch.43553e919263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280712#discussion_r1451608260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
> @@ -37,6 +39,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> +    gi-docgen

This does not sound right. Maybe try moving pkg-config around like in 63793f516e5164eace848e37e4852a3d33e71f93.
