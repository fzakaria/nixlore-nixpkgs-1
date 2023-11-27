From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Mon, 27 Nov 2023 00:53:44 +0000
Message-ID: <266868.rc1405525850@nixpkgs.nixlore.dev>
In-Reply-To: <266868.patch.342b6a741c59@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.patch.342b6a741c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1405525850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -69,6 +70,7 @@ stdenv.mkDerivation rec {
>      itstool
>      vala
>      gperf
> +    systemd

This should go to buildInputs 

```
libadwaita> /nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: warning: libsystemd.so.0, needed by /nix/store/zrimfl2g40q5s3rz74b3gmlccx26xda9-appstream-1.0.0/lib/libappstream.so.5, not found (try using -rpath or -rpath-link)
```
