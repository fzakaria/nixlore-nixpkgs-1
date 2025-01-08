From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lesspipe: 2.14 -> 2.17
Date: Wed, 08 Jan 2025 18:06:23 +0000
Message-ID: <371214.rc1907592947@nixpkgs.nixlore.dev>
In-Reply-To: <371214.patch.7233b53e3c3d@nixpkgs.nixlore.dev>
References: <371214@nixpkgs.nixlore.dev> <371214.patch.7233b53e3c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371214#discussion_r1907592947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lesspipe/package.nix b/pkgs/by-name/le/lesspipe/package.nix
> @@ -85,89 +85,84 @@ stdenv.mkDerivation rec {
>        ];
>        fake = {
>          # script guards usage behind has_cmd test function, it's safe to leave these external and optional
> -        external =

This is nothing you can fix but this behaviour by the new formatter is really dumb.
