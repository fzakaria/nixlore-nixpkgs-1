From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 18:42:24 +0000
Message-ID: <404179.rc2072681916@nixpkgs.nixlore.dev>
In-Reply-To: <404179.patch.7585a99587b1@nixpkgs.nixlore.dev>
References: <404179@nixpkgs.nixlore.dev> <404179.patch.7585a99587b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404179#discussion_r2072681916
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
> @@ -64,6 +79,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Code generator for array-based code on CPUs and GPUs";
>      homepage = "https://github.com/inducer/loopy";
> +    changelog = "https://github.com/inducer/loopy/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ tomasajt ];

Have you considered adding yourself as a maintainer for the package?
I don't really use it myself, but it seems like you do actually use it.
