From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcipmitool: init at 2.27.2
Date: Wed, 10 Jan 2024 12:47:24 +0000
Message-ID: <279957.rc1447340998@nixpkgs.nixlore.dev>
In-Reply-To: <279957.patch.d3c1e29cfc49@nixpkgs.nixlore.dev>
References: <279957@nixpkgs.nixlore.dev> <279957.patch.d3c1e29cfc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279957#discussion_r1447340998
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smcipmitool/default.nix b/pkgs/applications/misc/smcipmitool/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "SMCIPMItool";
> +  version = "2.27.2";
> +  buildVersion = "230221";
> +
> +  src = fetchurl {
> +    url = "https://www.supermicro.com/wdl/utility/SMCIPMItool/Linux/SMCIPMITool_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";

You can use `${version}_build.${buildVersion}` as the whole version
