From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Sat, 03 Aug 2024 09:59:13 +0000
Message-ID: <331862.rc1702666637@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702568494@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702568494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702666637
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +let
> +  version = "2.1.0";
> +in
> +stdenv.mkDerivation {
> +  pname = "gk-cli";
> +  inherit version;

i think it's the first time i see this pattern

what are the differences ? why `finalAttrs` is preferred over `let ... in` ?
