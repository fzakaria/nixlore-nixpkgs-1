From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sun, 24 Nov 2024 02:55:12 +0000
Message-ID: <358316.rc1855337124@nixpkgs.nixlore.dev>
In-Reply-To: <358316.rc1855325435@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.rc1855325435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855337124
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildGo123Module,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +
> +buildGo123Module rec {

Yes, it was a while ago since I wrote this derivation, the go version was 1.22 then in nixpkgs and pkgsite required go1.23+ in its go.mod. I will change it now.
