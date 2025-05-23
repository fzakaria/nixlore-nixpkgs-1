From: "guilledk" <guilledk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: `enableDebug` optional argument to CPython to enable `"--with-pydebug"` during build
Date: Fri, 23 May 2025 01:10:51 +0000
Message-ID: <409943.rc2103628239@nixpkgs.nixlore.dev>
In-Reply-To: <409943.rc2103627014@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev> <409943.rc2103627014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943#discussion_r2103628239
X-GitHub-Login: guilledk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -755,6 +759,8 @@ stdenv.mkDerivation (finalAttrs: {
>            --replace-fail "from sphinx.util import status_iterator" "from sphinx.util.display import status_iterator"
>        '';
>  
> +      debugEnabled = enableDebug;
> +

Left over from when I had added some tests for the package aliases, so not likely, removing and pushing with `-f`
