From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Thu, 08 Aug 2024 01:02:25 +0000
Message-ID: <333099.rc1708285084@nixpkgs.nixlore.dev>
In-Reply-To: <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev> <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#discussion_r1708285084
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    libnsl
> +    libtirpc
> +    libxcrypt
> +    rpcbind
> +    systemdLibs
> +  ];
> +
> +  src = fetchFromGitHub {

usually src comes after version
