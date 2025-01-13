From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binwalk: add missing dependencies & versionCheckHook
Date: Mon, 13 Jan 2025 18:31:29 +0000
Message-ID: <373404.rc1913639780@nixpkgs.nixlore.dev>
In-Reply-To: <373404.patch.a816427ee208@nixpkgs.nixlore.dev>
References: <373404@nixpkgs.nixlore.dev> <373404.patch.a816427ee208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373404#discussion_r1913639780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -18,16 +45,42 @@ rustPlatform.buildRustPackage rec {
>      repo = "binwalk";
>      tag = "v${version}";
>      hash = "sha256-em+jOnhCZH5EEJrhXTHmxiwpMcBr5oNU1+5IJ1H/oco=";
> +    fetchSubmodules = true;

The repo contains no .gitmodules file. Why do we need this?
