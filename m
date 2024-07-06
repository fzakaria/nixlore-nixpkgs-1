From: "andehen" <andehen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Sat, 06 Jul 2024 10:07:54 +0000
Message-ID: <320328.rc1667342737@nixpkgs.nixlore.dev>
In-Reply-To: <320328.rc1658358823@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.rc1658358823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1667342737
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  stdenv,

I tried this, but run into issues with the `preFixup` step with `patchelf`, as it depends on the dynamic linker which I guess is included with `stdenv`. Do you have any recommendations for solving that?
