From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: unstable-2024-02-03 -> 1.2.3-unstable-2024-02-11
Date: Sun, 11 Feb 2024 21:30:10 +0000
Message-ID: <288093.rc1485668311@nixpkgs.nixlore.dev>
In-Reply-To: <288093.patch.1d5f9ae48641@nixpkgs.nixlore.dev>
References: <288093@nixpkgs.nixlore.dev> <288093.patch.1d5f9ae48641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288093#discussion_r1485668311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -36,22 +37,24 @@
> [...]
>    strictDeps = true;
> -  strucutedAttrs = true;
> +  __strucutedAttrs = true;
>  
>    # Configure the Flutter/Dart build
>    sourceRoot = "source/flutter";
> -  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  pubspecLock = lib.importJSON ./pubspec.lock.json; # curl https://raw.githubusercontent.com/rustdesk/rustdesk/16db977fd81e14af62ec5ac7760a7661a5c24be8/flutter/pubspec.lock | yq

nit: maybe write it above this line to not make it so long
