From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sonar: init at 1.3.0
Date: Sat, 05 Apr 2025 11:05:05 +0000
Message-ID: <396265.rc2029841848@nixpkgs.nixlore.dev>
In-Reply-To: <396265.patch.5d21053e35b8@nixpkgs.nixlore.dev>
References: <396265@nixpkgs.nixlore.dev> <396265.patch.5d21053e35b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396265#discussion_r2029841848
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sonar/package.nix b/pkgs/by-name/ca/cargo-sonar/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitLab,
> +}:
> +rustPlatform.buildRustPackage rec {

any reason this is prefered? most other cargo-* packages and the mentions of `rust.Platform.buildRustPackage` in nixpkgs manual use `rec`
