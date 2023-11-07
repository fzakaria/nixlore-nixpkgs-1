From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 07 Nov 2023 20:39:21 +0000
Message-ID: <265991.rc1385537526@nixpkgs.nixlore.dev>
In-Reply-To: <265991.r1718691965@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.r1718691965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1385537526
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32521,6 +32521,8 @@ with pkgs;
>  
>    meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
>  
> +  mmj2 = callPackage ../applications/editors/mmj2 {};

This should be removed and the package should then be moved to the `pkgs/by-name/so/some-example/package.nix` hierarchy (:
