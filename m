From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 16:47:06 +0000
Message-ID: <411760.rc2112342398@nixpkgs.nixlore.dev>
In-Reply-To: <411760.patch.c50933c33f96@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev> <411760.patch.c50933c33f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#discussion_r2112342398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15900,6 +15900,7 @@ with pkgs;
>      polyml = polyml.overrideAttrs {
>        pname = "polyml-for-isabelle";
>        version = "2025";
> +      __intentionallyOverridingVersion = true; # Is this version override needed?

Asking in https://github.com/NixOS/nixpkgs/pull/389562/files#r2112338674

```suggestion
```
-----
(I suggest we don't block on an answer for this)
