From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.7.4 -> 0.8.1, cutter: 2.3.4 -> 2.4.1, cutterPlugins.jsdec: 0.7.0 -> 0.8.0, cutterPlugins.rz-ghidra: 0.7.0 -> 0.8.0
Date: Sun, 01 Jun 2025 08:19:06 +0000
Message-ID: <408117.rc2118875798@nixpkgs.nixlore.dev>
In-Reply-To: <408117.rc2110211518@nixpkgs.nixlore.dev>
References: <408117@nixpkgs.nixlore.dev> <408117.rc2110211518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408117#discussion_r2118875798
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/jsdec.nix b/pkgs/development/tools/analysis/rizin/jsdec.nix
> @@ -10,22 +10,24 @@
>  }:
>  
>  let
> +  version = "0.8.0";
> +
>    libquickjs = fetchFromGitHub {
> -    owner = "frida";
> +    owner = "quickjs-ng";

https://github.com/rizinorg/jsdec/commit/1576b650c12b24649571d70e57a1853dc3d40d01 the upstream switch, it was even long enough ago
