From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicefs: 1.2.3 -> 1.3.0
Date: Thu, 14 Aug 2025 18:52:11 +0000
Message-ID: <423131.rc2277473192@nixpkgs.nixlore.dev>
In-Reply-To: <423131.patch.cfea21e7485a@nixpkgs.nixlore.dev>
References: <423131@nixpkgs.nixlore.dev> <423131.patch.cfea21e7485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423131#discussion_r2277473192
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juicefs/package.nix b/pkgs/by-name/ju/juicefs/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "juicedata";
>      repo = "juicefs";
>      rev = "v${version}";
> -    hash = "sha256-qe8uhSSLeOsr0FmgoOVeZeIpP4Bv5/Viz5N90PGdc9o=";
> +    hash = "sha256-gSYyUJZrEbSHOFNwC5WZ0JYpnqfTZqxRIcbzrBwiLo0=";

hash mismatch error:

```
error: hash mismatch in fixed-output derivation '/nix/store/lls5d42hsch79hpz7kr6dxgcwq94qqfq-source.drv':
         specified: sha256-gSYyUJZrEbSHOFNwC5WZ0JYpnqfTZqxRIcbzrBwiLo0=
            got:    sha256-JQckOEoM40K5Tlq1Ti/vBIDdKqrtfnfy3JeJmp9K93o=
```
