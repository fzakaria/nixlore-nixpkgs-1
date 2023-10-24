From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diesel-cli-ext: fix package name
Date: Tue, 24 Oct 2023 02:00:02 +0000
Message-ID: <263007.rc1369463228@nixpkgs.nixlore.dev>
In-Reply-To: <263007.rc1369454376@nixpkgs.nixlore.dev>
References: <263007@nixpkgs.nixlore.dev> <263007.rc1369454376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263007#discussion_r1369463228
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-cli-ext/package.nix b/pkgs/by-name/di/diesel-cli-ext/package.nix
> @@ -4,7 +4,8 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "diesel-cli-ext";
> +  name = "diesel-cli-ext";

Thanks!
