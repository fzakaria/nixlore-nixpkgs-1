From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 09:16:07 +0000
Message-ID: <331071.rc1698185691@nixpkgs.nixlore.dev>
In-Reply-To: <331071.rc1698120477@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.rc1698120477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1698185691
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23170,7 +23170,6 @@ with pkgs;
>        { };
>    inherit (nvidiaCtkPackages)
>      nvidia-docker
> -    nvidia-podman

Yeah I guess let's put it in `aliases.nix` with a warning to avoid frustrating anyone
