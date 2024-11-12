From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devmode: make reusable
Date: Tue, 12 Nov 2024 08:34:27 +0000
Message-ID: <354556.rc1837678873@nixpkgs.nixlore.dev>
In-Reply-To: <354556.patch.0ca0659136fe@nixpkgs.nixlore.dev>
References: <354556@nixpkgs.nixlore.dev> <354556.patch.0ca0659136fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354556#discussion_r1837678873
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,22 +1,22 @@
> [...]
>  }:
>  let
>    inherit (nodejs_latest.pkgs) live-server;
> 
> -  error_page = writeShellScriptBin "error_page" ''
> -    echo "<!DOCTYPE html>
> +  error-page = writeShellScriptBin "error-page" ''
> +    cat << EOF

Neat trick
