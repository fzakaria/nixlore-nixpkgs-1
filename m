From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarts: init at 0.1.16-unstable-2025-05-04
Date: Fri, 09 May 2025 09:09:52 +0000
Message-ID: <402096.rc2081270199@nixpkgs.nixlore.dev>
In-Reply-To: <402096.rc2081179925@nixpkgs.nixlore.dev>
References: <402096@nixpkgs.nixlore.dev> <402096.rc2081179925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402096#discussion_r2081270199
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

> If a package is a commit from a repository without a version assigned, then the `version` attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date must be in `"YYYY-MM-DD"` format.
> Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
