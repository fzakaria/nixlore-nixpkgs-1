From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-go: init at 0.16.0
Date: Fri, 01 Mar 2024 00:23:00 +0000
Message-ID: <291216.rc1508337732@nixpkgs.nixlore.dev>
In-Reply-To: <291216.rc1507948938@nixpkgs.nixlore.dev>
References: <291216@nixpkgs.nixlore.dev> <291216.rc1507948938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291216#discussion_r1508337732
X-GitHub-Login: AndersonTorres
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

[Stop using nix-env.](https://stop-using-nix-env.privatevoid.net/)

For the sake of you and others.
