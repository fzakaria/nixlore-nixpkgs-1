From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 26 Nov 2024 21:21:00 +0000
Message-ID: <312995.rc1859240326@nixpkgs.nixlore.dev>
In-Reply-To: <312995.rc1857348662@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.rc1857348662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1859240326
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  config,
> +  lib,
> +  fetchFromGitHub,
> +  zlib,
> +  stdenv,
> +}:
> +stdenv.mkDerivation {

I have lost the edits that fixed that. `makeFlags` have been updated. Sorry :/
