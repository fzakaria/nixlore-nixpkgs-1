From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 20:02:16 +0000
Message-ID: <358085.rc1855259876@nixpkgs.nixlore.dev>
In-Reply-To: <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1855259876
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -108,13 +112,13 @@ in
> [...]
>    srcs = [
>      (fetchzip {
>        name = "source";
>        url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> -      hash = "sha256-58wgduTHGfuYohaPjNuAnLFrpXOosEYOk5gJvbxTlQk=";
> +      hash = "sha256-eB67wn5TXiB1+yS3ZF40uzliO/jcm55anffdJT++O24=";
>      })
>      (fetchgit {

Assets hash below needs to be updated manually.
