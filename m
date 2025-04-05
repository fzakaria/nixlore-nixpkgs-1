From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sat, 05 Apr 2025 19:16:05 +0000
Message-ID: <396406.rc2029949944@nixpkgs.nixlore.dev>
In-Reply-To: <396406.rc2029944908@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev> <396406.rc2029944908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#discussion_r2029949944
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "colcon-core";
> +  version = "0.19.0";
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-core";
> +    rev = version;
> +    sha256 = "sha256-R/TVHPT305PwaVSisP0TtbgjCFBwCZkXOAgkYhCKpyY=";

I use simply `sha256 = "";` and let nix give me the real hash. works every time.
