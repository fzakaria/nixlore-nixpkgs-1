From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: 0.0.28 -> 0.0.29
Date: Mon, 29 Jul 2024 11:43:21 +0000
Message-ID: <321117.rc1695069646@nixpkgs.nixlore.dev>
In-Reply-To: <321117.rc1693626830@nixpkgs.nixlore.dev>
References: <321117@nixpkgs.nixlore.dev> <321117.rc1693626830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321117#discussion_r1695069646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -64,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # `libxml2' provides `xmllint', needed at build-time and run-time.
>    # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
>    nativeBuildInputs = [
> +    autoreconfHook

I didn't try it or locally but I would expect building git or gitFull would fail.
