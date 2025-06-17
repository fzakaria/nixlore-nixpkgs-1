From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trzsz-ssh: init at 0.1.22
Date: Tue, 17 Jun 2025 18:32:58 +0000
Message-ID: <417517.rc2152918569@nixpkgs.nixlore.dev>
In-Reply-To: <417517.patch.de5e0637d544@nixpkgs.nixlore.dev>
References: <417517@nixpkgs.nixlore.dev> <417517.patch.de5e0637d544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417517#discussion_r2152918569
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

Consider using finalAttrs
