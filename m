From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.37.3 -> 0.38.0
Date: Tue, 30 Jan 2024 10:19:46 +0000
Message-ID: <284895.rc1470956046@nixpkgs.nixlore.dev>
In-Reply-To: <284895.patch.77401ae01e93@nixpkgs.nixlore.dev>
References: <284895@nixpkgs.nixlore.dev> <284895.patch.77401ae01e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284895#discussion_r1470956046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -2,21 +2,21 @@
> [...]
>    nameExecutable = pname;
>    src = fetchurl {
> -    url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
> +    url =
> +      "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
>      name = "Anytype-${version}.AppImage";
> -    sha256 = "sha256-W3p67L07XOEtXYluI+TvggXBdaNRadypZc9MO6QTh4M=";
> +    sha256 = "sha256-tcAOj7omrhyyG8elnAvbj/FtYaYOBeBkclpPHhSoass=";

```suggestion
    hash = "sha256-tcAOj7omrhyyG8elnAvbj/FtYaYOBeBkclpPHhSoass=";
```
hash is the new prefered way
