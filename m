From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nixpkgs-updaters-library: 1.1.0 -> 1.2.0
Date: Mon, 24 Feb 2025 06:37:34 +0000
Message-ID: <384625.rc1967096301@nixpkgs.nixlore.dev>
In-Reply-To: <384625.rc1967084259@nixpkgs.nixlore.dev>
References: <384625@nixpkgs.nixlore.dev> <384625.rc1967084259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384625#discussion_r1967096301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
> @@ -74,7 +74,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Boilerplate-less updater library for Nixpkgs ecosystems";
>      homepage = "https://github.com/PerchunPak/nixpkgs-updaters-library";
> -    changelog = "https://github.com/PerchunPak/nixpkgs-updaters-library/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/PerchunPak/nixpkgs-updaters-library/blob/${src.tag}/CHANGELOG.md";

Yes, the bot will unfortunately do that... Go ahead and revert this change.
