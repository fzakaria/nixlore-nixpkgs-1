From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-go: init at 0.16.0
Date: Thu, 29 Feb 2024 17:43:03 +0000
Message-ID: <291216.rc1507957417@nixpkgs.nixlore.dev>
In-Reply-To: <291216.rc1507948938@nixpkgs.nixlore.dev>
References: <291216@nixpkgs.nixlore.dev> <291216.rc1507948938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291216#discussion_r1507957417
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fm-go/package.nix b/pkgs/by-name/fm/fm-go/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, stdenv
> +}:
> +
> +let
> +  finalAttrs = {
> +    pname = "fm";

No, because there is no way 2 hashes of different packages would be the same.
