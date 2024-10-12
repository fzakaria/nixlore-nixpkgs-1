From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crow: init at 1.2
Date: Sat, 12 Oct 2024 20:07:45 +0000
Message-ID: <348112.rc1797769825@nixpkgs.nixlore.dev>
In-Reply-To: <348112.rc1797767999@nixpkgs.nixlore.dev>
References: <348112@nixpkgs.nixlore.dev> <348112.rc1797767999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348112#discussion_r1797769825
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  stdenv,
> +  runCommand,

ahh good catch i needed it before i figured out that `doCheck = true;` will do the trick
