From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Wed, 22 Nov 2023 01:26:01 +0000
Message-ID: <269005.rc1401395494@nixpkgs.nixlore.dev>
In-Reply-To: <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1401395494
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "cp-p";
> +  pname = "cp-p";
> +
> +  src = fetchFromGitHub {
> +    owner = "Naheel-Azawy";
> +    repo = "cp-p";
> +    rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
> +    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";

please use SRI hash (`hash = "...";`) format
