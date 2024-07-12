From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix build
Date: Fri, 12 Jul 2024 20:21:41 +0000
Message-ID: <326595.rc1676424065@nixpkgs.nixlore.dev>
In-Reply-To: <326595.patch.bfb000ff685c@nixpkgs.nixlore.dev>
References: <326595@nixpkgs.nixlore.dev> <326595.patch.bfb000ff685c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326595#discussion_r1676424065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -21,7 +21,7 @@
>  , ode
>  , opencascade-occt_7_6
>  , pkg-config
> -, python3Packages
> +, python311Packages

```suggestion
, python311Packages
, python3Packages ? python311Packages
```

Then you can skip the other modifications.
