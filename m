From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba-cpp: init at 2.0.5
Date: Sat, 09 Nov 2024 21:11:29 +0000
Message-ID: <352030.rc1835527636@nixpkgs.nixlore.dev>
In-Reply-To: <352030@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030#discussion_r1835527636
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -19,12 +19,12 @@
>  }:
>  stdenv.mkDerivation rec {
>    pname = "libmamba";
> -  version = "1.5.8";
> +  version = "2.0.2";

Actually, this should be a separate commit
