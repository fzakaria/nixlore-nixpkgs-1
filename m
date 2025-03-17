From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Mon, 17 Mar 2025 16:08:34 +0000
Message-ID: <390619.rc1999116735@nixpkgs.nixlore.dev>
In-Reply-To: <390619.rc1998841264@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.rc1998841264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r1999116735
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  buildGo124Module,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +}:
> +
> +buildGo124Module {

changed the commit message and put your change in. thx
