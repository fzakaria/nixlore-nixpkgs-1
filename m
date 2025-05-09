From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarts: init at 0.1.16-unstable-2025-05-04
Date: Fri, 09 May 2025 09:10:34 +0000
Message-ID: <402096.rc2081271333@nixpkgs.nixlore.dev>
In-Reply-To: <402096.rc2081179925@nixpkgs.nixlore.dev>
References: <402096@nixpkgs.nixlore.dev> <402096.rc2081179925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402096#discussion_r2081271333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "tarts";
> +  version = "0.1.16-unstable-2025-05-04";

This is totally fine by nixpkgs standard :smile:
