From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker: move default from 24.x to 27.x, docker_24 mark as vulnerable, docker_{25,26}: bump
Date: Fri, 26 Jul 2024 18:30:18 +0000
Message-ID: <330109.rc1693452865@nixpkgs.nixlore.dev>
In-Reply-To: <330109.rc1693384758@nixpkgs.nixlore.dev>
References: <330109@nixpkgs.nixlore.dev> <330109.rc1693384758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330109#discussion_r1693452865
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29916,7 +29916,7 @@ with pkgs;
>    inherit (callPackage ../applications/virtualization/docker {})
>      docker_24 docker_25 docker_26 docker_27;

Good point. I'm back at a computer on Monday. Anybody with availability feel free to take over if you like.
