From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Fri, 27 Sep 2024 06:48:02 +0000
Message-ID: <344515.rc1778092490@nixpkgs.nixlore.dev>
In-Reply-To: <344515.rc1776065591@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.rc1776065591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1778092490
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  meson,
> +  ninja,
> +  nix-update-script,

If r-ryantm opens a bad PR, we can just convert it into a draft PR to keep people from merging it. AFAIK that's what's usually done in cases where the update script did something undesirable.
