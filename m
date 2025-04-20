From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Sun, 20 Apr 2025 02:21:54 +0000
Message-ID: <399375.rc2051618055@nixpkgs.nixlore.dev>
In-Reply-To: <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev> <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#discussion_r2051618055
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  buildGo124Module,
> +  fetchFromGitHub,
> +}:
> +
> +buildGo124Module rec {

consider using just `buildGoModule`
