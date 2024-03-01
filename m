From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Fri, 01 Mar 2024 13:00:55 +0000
Message-ID: <282329.rc1508955470@nixpkgs.nixlore.dev>
In-Reply-To: <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1508955470
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "liba2i";
> +  version = "0.6";
> +
> +  src = fetchgit {
> +    url = "git://www.alejandro-colomar.es/src/alx/alx/lib/liba2i.git";
> +    rev = "0.6";

```suggestion
    rev = finalAttrs.version;
```
