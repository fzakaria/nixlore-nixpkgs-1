From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Tue, 29 Apr 2025 10:40:52 +0000
Message-ID: <402789.rc2066031171@nixpkgs.nixlore.dev>
In-Reply-To: <402789.r2802907254@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.r2802907254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2066031171
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holod/package.nix b/pkgs/by-name/ho/holod/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pkg-config,
> +  protobuf,
> +  pcre2,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "holod";

Why is the package name `holod` and not `holo-daemon`? The [convention](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming) recommends using the upstream name
