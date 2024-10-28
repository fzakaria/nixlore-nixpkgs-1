From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Mon, 28 Oct 2024 20:01:47 +0000
Message-ID: <326778.rc1819677956@nixpkgs.nixlore.dev>
In-Reply-To: <326778.rc1819650690@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.rc1819650690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1819677956
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newlisp";
> +  version = "10.7.5";
> +
> +  src = fetchurl {
> +    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";

> unless you allow overriding that

It is possible to override hash separately, see https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2209336570
