From: "mikansoro" <mikansoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Sun, 20 Apr 2025 23:21:21 +0000
Message-ID: <399375.rc2051830734@nixpkgs.nixlore.dev>
In-Reply-To: <399375.rc2051618055@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev> <399375.rc2051618055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#discussion_r2051830734
X-GitHub-Login: mikansoro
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

package requires go 1.24+, and `buildGoModule` currently builds with 1.23.
