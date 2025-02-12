From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-websocket: init at 0.2.0
Date: Wed, 12 Feb 2025 09:48:52 +0000
Message-ID: <381168.rc1952316095@nixpkgs.nixlore.dev>
In-Reply-To: <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
References: <381168@nixpkgs.nixlore.dev> <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381168#discussion_r1952316095
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-websocket";
> +  version = "0.2.0";
> +
> +  src = fetchurl {
> +    url = "https://files.dthompson.us/releases/guile-websocket/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-7jxj+I5WpqtGu99zrzl92eIZUThy69A4CsLzXnp4dpA=";

```suggestion
    hash = "sha256-7jxj+I5WpqtGu99zrzl92eIZUThy69A4CsLzXnp4dpA=";
```
