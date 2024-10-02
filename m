From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Wed, 02 Oct 2024 21:43:28 +0000
Message-ID: <344515.rc1785280845@nixpkgs.nixlore.dev>
In-Reply-To: <344515.rc1776065591@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.rc1776065591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1785280845
X-GitHub-Login: Pandapip1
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

FWIW I agree with @getchoo that `unstableGitUpdater` should be used right now (or the `updateScript` should be left blank), but I don't consider that blocking.
