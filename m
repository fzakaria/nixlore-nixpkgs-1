From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:49:09 +0000
Message-ID: <307833.rc1583946045@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.eb5f1e64f306@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.eb5f1e64f306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583946045
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -37,6 +37,8 @@
>    withTools ? false,
>    withUsdView ? false,
>    writeShellScriptBin,
> +  materialx,
> +  libXt,

Please alphabetize here and below.
