From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sun, 06 Oct 2024 20:05:13 +0000
Message-ID: <343038.rc1789231637@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1789231637
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,53 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  linuxPackages,
> +  pkgs,

I could be wrong here, but can we not simply import `git` instead of `pkgs` and replace `pkgs.git` -> `git` later in the derivation?
