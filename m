From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 04 Mar 2025 10:22:26 +0000
Message-ID: <383042.rc1979106726@nixpkgs.nixlore.dev>
In-Reply-To: <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1979106726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  rustPlatform,
> +  fetchFromGitHub,
> +  lib,

Please, stick `lib` at the very top.
