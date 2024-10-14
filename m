From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Mon, 14 Oct 2024 11:39:01 +0000
Message-ID: <348370.rc1799332817@nixpkgs.nixlore.dev>
In-Reply-To: <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1799332817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -68,7 +69,8 @@ stdenv.mkDerivation {
>      flex
>      texinfo
>    ]
> -  ++ (with perlPackages; [ JSON ]);
> +  ++ (with perlPackages; [ JSON ])

```suggestion
    flex
    perlPackages.JSON
    texinfo
  ]
```
