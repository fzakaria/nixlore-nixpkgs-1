From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1fps: init at 0.1.10
Date: Sun, 08 Sep 2024 18:04:27 +0000
Message-ID: <333281.rc1749312862@nixpkgs.nixlore.dev>
In-Reply-To: <333281.patch.cce070e794bf@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev> <333281.patch.cce070e794bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281#discussion_r1749312862
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  xorg,
> +}:
> +buildGoModule rec {
> +  pname = "_1fps";

This isn't an attribute name, so there's no need for the underscore here.
