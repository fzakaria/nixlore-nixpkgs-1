From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-eco: added fetchpatch; modernize
Date: Mon, 27 May 2024 09:44:49 +0000
Message-ID: <314534.rc1615802639@nixpkgs.nixlore.dev>
In-Reply-To: <314534.rc1615793797@nixpkgs.nixlore.dev>
References: <314534@nixpkgs.nixlore.dev> <314534.rc1615793797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314534#discussion_r1615802639
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-eco/package.nix b/pkgs/by-name/gh/gh-eco/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.1.3";
> +in
> +buildGoModule {
> +  pname = "gh-eco";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "coloradocolby";

More then happy too.
