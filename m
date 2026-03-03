From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-manager: init at 1.1.4
Date: Tue, 03 Mar 2026 11:45:51 +0000
Message-ID: <425497.rc2877797851@nixpkgs.nixlore.dev>
In-Reply-To: <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
References: <425497@nixpkgs.nixlore.dev> <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425497#discussion_r2877797851
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      url = "https://github.com/netresearch/ldap-manager/pull/462.patch";
> +      hash = "sha256-HzmHeVDWTcczdTz2VGpCKZP1TAqB/E5vCBoDJuUErw0=";
> +    })
> +  ];
> +
> +  preBuild =
> +    let
> +      frontend = stdenvNoCC.mkDerivation {

Move at the top of the derivation in a `let in`.
