From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sonar: init at 1.3.0
Date: Sat, 05 Apr 2025 11:15:51 +0000
Message-ID: <396265.rc2029843842@nixpkgs.nixlore.dev>
In-Reply-To: <396265.rc2029841848@nixpkgs.nixlore.dev>
References: <396265@nixpkgs.nixlore.dev> <396265.rc2029841848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396265#discussion_r2029843842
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

ok, thanks for the hint, it makes sense, it will ease changing the version with an override: https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs

would it make sense to make this change in the other packages as well (on other prs obviously)?
