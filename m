From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Thu, 28 Dec 2023 21:40:47 +0000
Message-ID: <271658.rc1437891820@nixpkgs.nixlore.dev>
In-Reply-To: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1437891820
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    ln -s ${lib.getExe clash-meta} $out/bin/clash-meta
> +    ln -s ${lib.getExe mihomo} $out/bin/clash-meta

Is this still called clash-meta?
