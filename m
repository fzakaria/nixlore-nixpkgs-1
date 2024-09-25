From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Wed, 25 Sep 2024 22:35:00 +0000
Message-ID: <344515.rc1776065591@nixpkgs.nixlore.dev>
In-Reply-To: <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1776065591
X-GitHub-Login: getchoo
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

```suggestion
```
I believe using this right now can make the package auto-update to 0.0.1. We should be using `unstableGitUpdater` instead
