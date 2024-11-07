From: "dsluijk" <dsluijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio: fix build deps
Date: Thu, 07 Nov 2024 19:53:40 +0000
Message-ID: <354265.rc1833272047@nixpkgs.nixlore.dev>
In-Reply-To: <354265.patch.a224f9267f98@nixpkgs.nixlore.dev>
References: <354265@nixpkgs.nixlore.dev> <354265.patch.a224f9267f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354265#discussion_r1833272047
X-GitHub-Login: dsluijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -28,6 +28,7 @@
>    mesa,
>    mpfr,
>    nlopt,
> +  slic3r,

I think believe this is doing much, since it's never used anywhere. I also think bambu studio ships their own version, so it might be error prone to override
