From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.yajl-tcl: init at 1.8.1
Date: Sun, 01 Jun 2025 11:47:18 +0000
Message-ID: <409398.rc2119057768@nixpkgs.nixlore.dev>
In-Reply-To: <409398.rc2100731142@nixpkgs.nixlore.dev>
References: <409398@nixpkgs.nixlore.dev> <409398.rc2100731142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409398#discussion_r2119057768
X-GitHub-Login: fgaz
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

I blame nix-init :sweat_smile:
