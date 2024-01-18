From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-folders: init at unstable-2023-03-18
Date: Thu, 18 Jan 2024 20:02:22 +0000
Message-ID: <280975.rc1457923722@nixpkgs.nixlore.dev>
In-Reply-To: <280975@nixpkgs.nixlore.dev>
References: <280975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280975#discussion_r1457923722
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/sweet-folders/default.nix b/pkgs/data/icons/sweet-folders/default.nix
> @@ -0,0 +1,33 @@
> +{ lib

I'm having a hard time building the package, because it's not in `pkgs/by-name` and not included in `pkgs/top-level/all-packages.nix`. I think it would be best if you moved it to `pkgs/by-name/sw/sweet-folders/package.nix`
