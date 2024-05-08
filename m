From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.0 -> 1.8.2
Date: Wed, 08 May 2024 17:17:37 +0000
Message-ID: <309806.rc1594367844@nixpkgs.nixlore.dev>
In-Reply-To: <309806.rc1593656506@nixpkgs.nixlore.dev>
References: <309806@nixpkgs.nixlore.dev> <309806.rc1593656506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309806#discussion_r1594367844
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -63,11 +63,18 @@ buildNpmPackage rec {
>      chmod u+x ./post_install.sh && patchShebangs ./post_install.sh
>    '';
>  
> +  enableParallelBuilding = true;

Done. Thanks!
