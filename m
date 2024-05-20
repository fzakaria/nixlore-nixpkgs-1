From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dwarfs:_0.7.5_=E2=86=92_0.9.9?=
Date: Mon, 20 May 2024 20:11:52 +0000
Message-ID: <312656.rc1607224905@nixpkgs.nixlore.dev>
In-Reply-To: <312656.patch.24d3f81575f4@nixpkgs.nixlore.dev>
References: <312656@nixpkgs.nixlore.dev> <312656.patch.24d3f81575f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312656#discussion_r1607224905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -1,50 +1,54 @@
> [...]
> +let
>    pname = "dwarfs";
> -  version = "0.7.5";
> -
> +  version = "0.9.9";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

Avoiding rec here is kinda pointless but whatever
