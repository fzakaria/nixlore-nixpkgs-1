From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: 0.10.2 -> 0.10.3
Date: Mon, 06 May 2024 10:06:21 +0000
Message-ID: <309516.rc1590796644@nixpkgs.nixlore.dev>
In-Reply-To: <309516.patch.1490b778282e@nixpkgs.nixlore.dev>
References: <309516@nixpkgs.nixlore.dev> <309516.patch.1490b778282e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309516#discussion_r1590796644
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -1,71 +1,72 @@
> [...]
> -, wireplumber
> -, wrapGAppsHook3
> +{
> +  lib,
> +  stdenv,
> +  bash,
> +  fetchFromGitHub,
> +  fetchFromGitLab,

`fetchFromGitLab` should be removed since it isn't being used.
