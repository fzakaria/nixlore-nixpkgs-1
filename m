From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Tue, 17 Dec 2024 22:37:24 +0000
Message-ID: <362517.rc1889321640@nixpkgs.nixlore.dev>
In-Reply-To: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev> <362517.patch.622033733c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517#discussion_r1889321640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +    # Fix https://github.com/postfixadmin/postfixadmin/issues/872
> +    (fetchpatch2 {
> +      url = "https://github.com/postfixadmin/postfixadmin/commit/8ec9140673afd9996a3f81cca600ea0e5bd31cf8.patch";
> +      hash = "sha256-OLkWeVL5ryuIONb/RF6Uv7UQDfVsbEkrx50rMDungGI=";
> +    })
> +  ];
> +
> +  strictDeps = true;

there are no buildInputs here, so strictDeps is pretty useless
