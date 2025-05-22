From: "TheTaoOfSu" <TheTaoOfSu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deutex: init at 5.2.3
Date: Thu, 22 May 2025 12:24:28 +0000
Message-ID: <409483.rc2102430331@nixpkgs.nixlore.dev>
In-Reply-To: <409483.rc2100870905@nixpkgs.nixlore.dev>
References: <409483@nixpkgs.nixlore.dev> <409483.rc2100870905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409483#discussion_r2102430331
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  stdenv,
> +  lib,
> +  autoreconfHook,
> +  fetchFromGitHub,
> +  pkg-config,
> +  ...

Removed, thanks for pointing it out.
