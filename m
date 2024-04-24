From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Wed, 24 Apr 2024 18:45:57 +0000
Message-ID: <306589.rc1578359314@nixpkgs.nixlore.dev>
In-Reply-To: <306589.rc1578313681@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev> <306589.rc1578313681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#discussion_r1578359314
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -0,0 +1,65 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +}:

I am using the new [`nixfmt`](https://github.com/NixOS/nixfmt) implementation avaliable as `nixfmt-rfc-style`, which will be the new default for the entire repo in the future. I've been using it in new PRs so that when they format the entire repository I wont get unexpected changes.
