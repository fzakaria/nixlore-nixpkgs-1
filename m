From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.yajl-tcl: init at 1.8.1
Date: Mon, 09 Feb 2026 21:48:20 +0000
Message-ID: <409398.rc2784687384@nixpkgs.nixlore.dev>
In-Reply-To: <409398.rc2100731142@nixpkgs.nixlore.dev>
References: <409398@nixpkgs.nixlore.dev> <409398.rc2100731142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409398#discussion_r2784687384
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +mkTclDerivation rec {
> +  pname = "yajl-tcl";
> +  version = "1.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "flightaware";
> +    repo = "yajl-tcl";
> +    rev = "v${version}";

agreed. too many new packages have this issue. someone on the nix-init team needs to fix this lol
