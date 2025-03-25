From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Tue, 25 Mar 2025 06:35:19 +0000
Message-ID: <392566.rc2011411535@nixpkgs.nixlore.dev>
In-Reply-To: <392566.patch.2e803153e69d@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev> <392566.patch.2e803153e69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#discussion_r2011411535
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyaa/package.nix b/pkgs/by-name/ny/nyaa/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  rustPlatform,
> +  versionCheckHook,
> +}:

personally would sort by order of usage, but doesn't really matter.
