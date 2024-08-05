From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Mon, 05 Aug 2024 17:18:59 +0000
Message-ID: <331862.rc1704422605@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702568494@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702568494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1704422605
X-GitHub-Login: afh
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

Unfortunately I don't have a well-educated answer for that, @pinage404. It's one of the many areas where I can deepen knowledge about nixpkgs myself.

In the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/using/overrides.chapter.md#pkgoverrideattrs-sec-pkg-overrideattrs) I found the following:

> The argument finalAttrs refers to the final attributes passed to mkDerivation, plus the finalPackage attribute which is equal to the result of mkDerivation or subsequent overrideAttrs calls.
