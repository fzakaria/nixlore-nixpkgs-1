From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speed-cloudflare-cli: init at 2.0.3-unstable-2024-05-15
Date: Fri, 04 Apr 2025 21:28:25 +0000
Message-ID: <394982.rc2029456561@nixpkgs.nixlore.dev>
In-Reply-To: <394982.rc2029332426@nixpkgs.nixlore.dev>
References: <394982@nixpkgs.nixlore.dev> <394982.rc2029332426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394982#discussion_r2029456561
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedtest-cloudflare-cli/package.nix b/pkgs/by-name/sp/speedtest-cloudflare-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  nodejs,
> +}:
> +stdenv.mkDerivation {
> +  pname = "speed-cloudflare-cli";
> +  version = "2.0.3";

Ah, slipped my mind, good catch. Updated :+1:
