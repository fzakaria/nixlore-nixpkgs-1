From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: init at 0-unstable-2024-12-10
Date: Tue, 10 Dec 2024 05:34:43 +0000
Message-ID: <363738.rc1877348059@nixpkgs.nixlore.dev>
In-Reply-To: <363738.rc1876905995@nixpkgs.nixlore.dev>
References: <363738@nixpkgs.nixlore.dev> <363738.rc1876905995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363738#discussion_r1877348059
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +pkgs.buildGoModule rec {
> +  pname = "jjui";
> +  version = "b1f467fcef89a6f9e57a5be2108bb0ef34f1442d";

Aha. I was not sure how to handle the commit version naming. Cheers for clearing that out. Fixed. And thank you for the thorough review.
