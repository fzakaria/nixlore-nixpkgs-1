From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.7.0 -> 2.7.2
Date: Thu, 07 Nov 2024 14:34:40 +0000
Message-ID: <352480.rc1832787878@nixpkgs.nixlore.dev>
In-Reply-To: <352480.rc1830662168@nixpkgs.nixlore.dev>
References: <352480@nixpkgs.nixlore.dev> <352480.rc1830662168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352480#discussion_r1832787878
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -95,12 +94,15 @@ stdenv.mkDerivation rec {
>      patchShebangs demo/install-file.py
>    '';
>  
> +  updateScript = nix-update-script {};

Oops yep, thanks for catching that! It should be! I'll open a new PR
