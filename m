From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.37.3 -> 0.38.0
Date: Tue, 30 Jan 2024 10:18:50 +0000
Message-ID: <284895.rc1470954894@nixpkgs.nixlore.dev>
In-Reply-To: <284895.patch.77401ae01e93@nixpkgs.nixlore.dev>
References: <284895@nixpkgs.nixlore.dev> <284895.patch.77401ae01e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284895#discussion_r1470954894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -2,21 +2,21 @@
> [...]
> -  version = "0.37.3";
> +  version = "0.38.0";
>    name = "Anytype-${version}";
>    nameExecutable = pname;
>    src = fetchurl {
> -    url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
> +    url =
> +      "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";

```suggestion
    url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
```
please also revert the other formatting changes. The current formatting is more aligned with the rest of nixpkgs.
