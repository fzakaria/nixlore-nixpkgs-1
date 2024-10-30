From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Wed, 30 Oct 2024 00:18:58 +0000
Message-ID: <351706.rc1821686578@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#discussion_r1821686578
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docbook/generic-sgml-dtd.nix b/pkgs/by-name/do/docbook/generic-sgml-dtd.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "docbook";
> +  inherit version;
> +
> +  srcs = [
> +    (fetchurl {
> +      url =
> +        if isNull url then

AFAICR `isNull` was deprecated.
