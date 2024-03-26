From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xemu: refactor
Date: Tue, 26 Mar 2024 11:07:10 +0000
Message-ID: <294762.rc1539019689@nixpkgs.nixlore.dev>
In-Reply-To: <294762.rc1527633360@nixpkgs.nixlore.dev>
References: <294762@nixpkgs.nixlore.dev> <294762.rc1527633360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294762#discussion_r1539019689
X-GitHub-Login: AndersonTorres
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



Well, I tried to list the scripts but it became unmanageable too fast.

I will review this later.
