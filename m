From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libitl: init at 0.1.8
Date: Sun, 26 May 2024 08:52:48 +0000
Message-ID: <314794.rc1615135124@nixpkgs.nixlore.dev>
In-Reply-To: <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
References: <314794@nixpkgs.nixlore.dev> <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314794#discussion_r1615135124
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libitl/package.nix b/pkgs/by-name/li/libitl/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libitl";
> +  version = "0.1.8";
> +
> +  nativeBuildInputs = [ cmake ];
> +  outputs = [ "out" ];

```suggestion
```

This is implied by default.
