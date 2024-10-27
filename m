From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 27 Oct 2024 12:56:52 +0000
Message-ID: <320264.rc1818084632@nixpkgs.nixlore.dev>
In-Reply-To: <320264.rc1817084092@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.rc1817084092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1818084632
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -1,7 +1,19 @@
> [...]
> -
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  ant,
> +  jdk8,

yeah makes sense thanks
