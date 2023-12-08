From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Fri, 08 Dec 2023 09:25:42 +0000
Message-ID: <269224.rc1420165989@nixpkgs.nixlore.dev>
In-Reply-To: <269224.rc1412766036@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.rc1412766036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1420165989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  dontUnpack = true;
> +
> +  postInstall = ''
> +    for i in ''${srcs[@]}; do

with `__structuredAttrs` it would be correct ;)
