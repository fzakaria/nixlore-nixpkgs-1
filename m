From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.7.0 -> 2.7.2
Date: Wed, 06 Nov 2024 09:27:28 +0000
Message-ID: <352480.rc1830662168@nixpkgs.nixlore.dev>
In-Reply-To: <352480.patch.64f48f8912f0@nixpkgs.nixlore.dev>
References: <352480@nixpkgs.nixlore.dev> <352480.patch.64f48f8912f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352480#discussion_r1830662168
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -95,12 +94,15 @@ stdenv.mkDerivation rec {
>      patchShebangs demo/install-file.py
>    '';
>  
> +  updateScript = nix-update-script {};

Shouldn't this be `passthru.updateScript` instead?
