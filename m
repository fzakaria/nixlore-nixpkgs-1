From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: init at 0.3.1
Date: Mon, 10 Mar 2025 10:13:42 +0000
Message-ID: <385510.rc1986989505@nixpkgs.nixlore.dev>
In-Reply-To: <385510.rc1986422005@nixpkgs.nixlore.dev>
References: <385510@nixpkgs.nixlore.dev> <385510.rc1986422005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385510#discussion_r1986989505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdq/package.nix b/pkgs/by-name/md/mdq/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

I was not aware about this. This pattern has been pushed globally in nixpkgs for a while now.
It is supposed to help with overriding packages.
