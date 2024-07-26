From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker: move default from 24.x to 27.x, docker_24 mark as vulnerable, docker_{25,26}: bump
Date: Fri, 26 Jul 2024 17:29:50 +0000
Message-ID: <330109.rc1693384758@nixpkgs.nixlore.dev>
In-Reply-To: <330109.patch.b381163c0b6e@nixpkgs.nixlore.dev>
References: <330109@nixpkgs.nixlore.dev> <330109.patch.b381163c0b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330109#discussion_r1693384758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29916,7 +29916,7 @@ with pkgs;
>    inherit (callPackage ../applications/virtualization/docker {})
>      docker_24 docker_25 docker_26 docker_27;

We should at least mark docker_24 as insecure.
