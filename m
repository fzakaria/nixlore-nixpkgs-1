From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play: init at 1.5.8
Date: Fri, 18 Oct 2024 22:45:52 +0000
Message-ID: <349627.rc1807075333@nixpkgs.nixlore.dev>
In-Reply-To: <349627.patch.942de9aafb51@nixpkgs.nixlore.dev>
References: <349627@nixpkgs.nixlore.dev> <349627.patch.942de9aafb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349627#discussion_r1807075333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +
> +buildGoModule rec {
> +  pname = "google-play";
> +  version = "2024-10-18";

Why not package https://github.com/3052/google/releases/tag/v1.5.8 ?
