From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.7.4 -> 0.8.1, cutter: 2.3.4 -> 2.4.1, cutterPlugins.jsdec: 0.7.0 -> 0.8.0, cutterPlugins.rz-ghidra: 0.7.0 -> 0.8.0
Date: Tue, 27 May 2025 20:48:28 +0000
Message-ID: <408117.rc2110211518@nixpkgs.nixlore.dev>
In-Reply-To: <408117.patch.685bceab6439@nixpkgs.nixlore.dev>
References: <408117@nixpkgs.nixlore.dev> <408117.patch.685bceab6439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408117#discussion_r2110211518
X-GitHub-Login: tnias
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

Owner change looked fishy at first, but seems to align with upstream: https://github.com/rizinorg/jsdec/blob/v0.8.0/subprojects/libquickjs.wrap
