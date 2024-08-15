From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Thu, 15 Aug 2024 22:08:17 +0000
Message-ID: <334269.rc1719059533@nixpkgs.nixlore.dev>
In-Reply-To: <334269.rc1714838164@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.rc1714838164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1719059533
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -149,6 +155,7 @@ stdenv.mkDerivation {
>        toml11
>        lix-doc
>      ]
> +    ++ lib.optionals (!isLegacyParser) [ pegtl ]

yup exactly.
