From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: 2.14.2 -> 2.15.0
Date: Tue, 08 Oct 2024 09:36:33 +0000
Message-ID: <347261.rc1791547377@nixpkgs.nixlore.dev>
In-Reply-To: <347261.patch.0b3c388af037@nixpkgs.nixlore.dev>
References: <347261@nixpkgs.nixlore.dev> <347261.patch.0b3c388af037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347261#discussion_r1791547377
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -2,35 +2,35 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  pnpm_8,
> +  pnpm_9,

@jfvillablanca I know you just following existing pattern, but such overrides are preferred to be done in all-packages.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
