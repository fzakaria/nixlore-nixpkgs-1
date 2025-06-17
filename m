From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 20:33:04 +0000
Message-ID: <417630.rc2153119586@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153119586
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchurl, unzip, jre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "structurizr-cli";
> +  version = "v2025.05.28";
> +
> +  src = fetchurl {
> +    url = "https://github.com/structurizr/cli/releases/download/v${version}/structurizr-cli.zip";

How does this work? This would try to download `https://github.com/structurizr/cli/releases/download/vv2025.05.28/structurizr-cli.zip` which probably doesn't exist?
