From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Fri, 01 Dec 2023 18:45:31 +0000
Message-ID: <271444.rc1412459654@nixpkgs.nixlore.dev>
In-Reply-To: <271444.patch.8cf720ba33e5@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev> <271444.patch.8cf720ba33e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#discussion_r1412459654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    (lib.cmakeBool "QT6" isQt6)
> +    # tricks CMake into using this CA bundle file if it is not accessible (in a sandbox)
> +    "-Dqca_CERTSTORE=/etc/ssl/certs/ca-certificates.crt"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Qt Cryptographic Architecture";
> +    homepage = "http://delta.affinix.com/qca";

```suggestion
    homepage = "https://invent.kde.org/libraries/qca";
```
