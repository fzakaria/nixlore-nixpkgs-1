From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_image_2_0: drop
Date: Sun, 20 Apr 2025 14:18:27 +0000
Message-ID: <400338.rc2051734525@nixpkgs.nixlore.dev>
In-Reply-To: <400338.patch.837546493395@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev> <400338.patch.837546493395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338#discussion_r2051734525
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_image_2_0/package.nix b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
> @@ -1,17 +0,0 @@
> -# Dependency of pygame, toppler

Thanks for dropping this! This should however get an entry in `pkgs/top-level/aliases.nix`
