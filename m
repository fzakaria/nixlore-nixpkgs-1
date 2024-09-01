From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelephense: remove from nodePackages
Date: Sun, 01 Sep 2024 09:12:34 +0000
Message-ID: <338761.rc1740018160@nixpkgs.nixlore.dev>
In-Reply-To: <338761.rc1740011147@nixpkgs.nixlore.dev>
References: <338761@nixpkgs.nixlore.dev> <338761.rc1740011147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338761#discussion_r1740018160
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelephense/package.nix b/pkgs/by-name/in/intelephense/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "intelephense";
> +  version = "1.12.5";
> +in
> +buildNpmPackage {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/${pname}/-/${pname}-${version}.tgz";

Ah yeah, forgot about that :) Done.
