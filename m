From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: add arm package
Date: Fri, 21 Mar 2025 04:43:21 +0000
Message-ID: <391709.rc2006839447@nixpkgs.nixlore.dev>
In-Reply-To: <391709.rc2006698487@nixpkgs.nixlore.dev>
References: <391709@nixpkgs.nixlore.dev> <391709.rc2006698487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391709#discussion_r2006839447
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
> @@ -17,11 +17,21 @@
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ticktick";
>    version = "6.0.21";
> +  baseUrl = "https://d2atcrkye2ik4e.cloudfront.net/download";

ok, I moved it into the let clause. let me know if I should set the version differently now.
