From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xemu: refactor
Date: Sun, 17 Mar 2024 22:52:44 +0000
Message-ID: <294762.rc1527633360@nixpkgs.nixlore.dev>
In-Reply-To: <294762.patch.8e4b61dc907e@nixpkgs.nixlore.dev>
References: <294762@nixpkgs.nixlore.dev> <294762.patch.8e4b61dc907e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294762#discussion_r1527633360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
> @@ -91,13 +92,18 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> -  preConfigure = ''
> +  postPatch = ''
>      patchShebangs .

Can we limit that to some directories?
