From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Mon, 30 Jun 2025 19:15:48 +0000
Message-ID: <420916.rc2175735797@nixpkgs.nixlore.dev>
In-Reply-To: <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2175735797
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -26,6 +26,10 @@ buildPythonPackage rec {
>      hash = "sha256-UTeZXlNuSWDOcBRVbUUWJ3mQnZZQr17aTw6rRA5DRNI=";
>    };
>  
> +  patches = [
> +    ./coerce-numpy-to-int.patch

Please give a short comment what it does and possibly link to the upstream issue, so that we known when it can be removed :)
