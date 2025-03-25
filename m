From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Tue, 25 Mar 2025 07:38:28 +0000
Message-ID: <392566.rc2011491152@nixpkgs.nixlore.dev>
In-Reply-To: <392566.rc2011411535@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev> <392566.rc2011411535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#discussion_r2011491152
X-GitHub-Login: KSJ2000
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

awful way of sorting; it can't be applied everywhere
think about it: how would you sort by usage in native/buildInputs/other?
