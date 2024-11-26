From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Tue, 26 Nov 2024 12:10:34 +0000
Message-ID: <336094.rc1858397160@nixpkgs.nixlore.dev>
In-Reply-To: <336094.rc1858168497@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.rc1858168497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1858397160
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tagspaces";
> +  version = "5.9.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tagspaces/tagspaces/releases/download/v${version}/tagspaces-linux-amd64-${version}.deb";

Sure, absolutely. We would need a version for Mac and one for Linux. This PR just tried to build it from source (and failed). But as an interim solution a prebuilt package would be an alternative 👍
