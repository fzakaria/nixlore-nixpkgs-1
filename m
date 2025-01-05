From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Sun, 05 Jan 2025 18:18:52 +0000
Message-ID: <367650.rc1903317670@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1903317109@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1903317109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1903317670
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "notion-app";
> +  version = info.version;
> +
> +  src = fetchurl { inherit (info) url hash; };
> +
> +  sourceRoot = ".";
> +  nativeBuildInputs = [ unzip ];
> +  installPhase = ''

Indeed, good catch :
