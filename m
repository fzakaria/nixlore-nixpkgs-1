From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxvpn: update bootstrap.json path
Date: Fri, 01 Nov 2024 18:44:56 +0000
Message-ID: <345190.rc1826177867@nixpkgs.nixlore.dev>
In-Reply-To: <345190.patch.60c3d109ffe0@nixpkgs.nixlore.dev>
References: <345190@nixpkgs.nixlore.dev> <345190.patch.60c3d109ffe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345190#discussion_r1826177867
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation {
>  
>    cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DSYSTEMD=1" ];
>  
> -  postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/";
> +  postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/bootstrap.json";

This will not change the location of the file.
