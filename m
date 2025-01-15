From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 7.0.1 -> 8.0.0
Date: Wed, 15 Jan 2025 14:49:04 +0000
Message-ID: <372777.rc1916790983@nixpkgs.nixlore.dev>
In-Reply-To: <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
References: <372777@nixpkgs.nixlore.dev> <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372777#discussion_r1916790983
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -12,7 +12,7 @@
>  let
>    pname = "rqbit";
>  
> -  version = "7.0.1";
> +  version = "8.0.0";
>  
>    src = fetchFromGitHub {

You need to update src.hash and npmDepsHash too.

Also the `lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];` below can be removed.
