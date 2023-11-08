From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odin: dev-2023-08 -> dev-2023-11
Date: Wed, 08 Nov 2023 14:04:23 +0000
Message-ID: <266265.rc1386671356@nixpkgs.nixlore.dev>
In-Reply-To: <266265.patch.0448410430cc@nixpkgs.nixlore.dev>
References: <266265@nixpkgs.nixlore.dev> <266265.patch.0448410430cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266265#discussion_r1386671356
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "ols";
> -  version = "nightly-2023-07-09";
> +  version = "nightly-unstable-2023-11-04";

You can keep the version string the same, without the added `unstable-`
