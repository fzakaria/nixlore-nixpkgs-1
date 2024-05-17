From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Fri, 17 May 2024 07:09:35 +0000
Message-ID: <312290.rc1604451215@nixpkgs.nixlore.dev>
In-Reply-To: <312290.patch.18d8d7757abe@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.patch.18d8d7757abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1604451215
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -10,18 +10,39 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "GeopJr";
>      repo = "Collision";
>      rev = "v${version}";
> -    hash = "sha256-Qxe4ILDdfYfxu95EvKRTvkAOgDIZDiLymBlZouBWn0M=";
> +    hash = "sha256-Bo/u0UYM/N7tLqdCs2OU5pdj2s9LXPooSR1PCGk9dSc=";
>    };
> -  patches = [ ./make.patch ];

You should delete the make.patch file if you don't use it
