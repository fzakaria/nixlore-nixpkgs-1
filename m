From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Thu, 08 Aug 2024 20:55:33 +0000
Message-ID: <333099.rc1710286626@nixpkgs.nixlore.dev>
In-Reply-To: <333099.rc1708285084@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev> <333099.rc1708285084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#discussion_r1710286626
X-GitHub-Login: BarrOff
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

Has been fixed in [`8e49884` (#333099)](https://github.com/NixOS/nixpkgs/pull/333099/commits/8e498848af210a5a743e44fbfd5ac4f28d657969)
