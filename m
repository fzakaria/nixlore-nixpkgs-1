From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 11 May 2025 13:21:32 +0000
Message-ID: <404158.rc2083523181@nixpkgs.nixlore.dev>
In-Reply-To: <404158.rc2083519783@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.rc2083519783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2083523181
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  maven,
> +  jdk21_headless,
> +  makeBinaryWrapper,
> +  lib,
> +  callPackage,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  plant-it-frontend,

An oversight on my end, sorry.
