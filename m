From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Thu, 26 Sep 2024 06:35:23 +0000
Message-ID: <344515.rc1776462558@nixpkgs.nixlore.dev>
In-Reply-To: <344515.rc1776065591@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.rc1776065591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1776462558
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

But I don't think we want to stay on an unstable version forever. I only chose to do so for now, as there were some minor fixes already.
