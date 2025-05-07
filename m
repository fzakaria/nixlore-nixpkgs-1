From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: add *bin files
Date: Wed, 07 May 2025 20:15:50 +0000
Message-ID: <405024.rc2078426259@nixpkgs.nixlore.dev>
In-Reply-To: <405024.patch.cdae47b06c09@nixpkgs.nixlore.dev>
References: <405024@nixpkgs.nixlore.dev> <405024.patch.cdae47b06c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405024#discussion_r2078426259
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -44,9 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/usr/share/zapret/init.d/sysv
>      mkdir -p $out/usr/share/docs
> +    mkdir -p $out/libexec

`libexec` is used for executables, AFAICT these fakes are just data files so I guess they should go into `share`
