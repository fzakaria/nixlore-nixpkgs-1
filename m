From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcoo: make deterministic and clean up
Date: Wed, 03 Jan 2024 20:53:14 +0000
Message-ID: <278530.rc1440937676@nixpkgs.nixlore.dev>
In-Reply-To: <278530.patch.ca8e544e4e3d@nixpkgs.nixlore.dev>
References: <278530@nixpkgs.nixlore.dev> <278530.patch.ca8e544e4e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278530#discussion_r1440937676
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcoo/default.nix b/pkgs/applications/misc/calcoo/default.nix
> @@ -3,34 +3,33 @@
>  , fetchzip
>  , ant
>  , jdk
> +, jre
>  , makeWrapper
> +, canonicalize-jars-hook

Personal TOC: after stdenv, everything is ASCIIbetical.

I know that [issuing stylistic comments bring some heat](https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873501290), but since I am responsible for this code and this TOC _helps me do a well-structured review_, I will suggest this:

```suggestion
, ant
, canonicalize-jars-hook
, jdk
, jre
, makeWrapper
```
