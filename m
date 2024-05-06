From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 13:41:48 +0000
Message-ID: <309555.rc1591033948@nixpkgs.nixlore.dev>
In-Reply-To: <309555.rc1591031430@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev> <309555.rc1591031430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555#discussion_r1591033948
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform

Fixed!
