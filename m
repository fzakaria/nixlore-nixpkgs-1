From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 19:08:30 +0000
Message-ID: <404179.rc2072687054@nixpkgs.nixlore.dev>
In-Reply-To: <404179.rc2072681916@nixpkgs.nixlore.dev>
References: <404179@nixpkgs.nixlore.dev> <404179.rc2072681916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404179#discussion_r2072687054
X-GitHub-Login: qbisi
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

Yes, i do see in nixos discourse, Inspired.
Not until you mention this did i realize it is right in your repo.

I have finished the recipe for most part of firedrakeProject in my private repo https://github.com/qbisi/nur-fem.

Firedrake has recently released their first stable release, which motivated me to port the recipe to nixpkgs.
Here are some related pr.
https://github.com/NixOS/nixpkgs/pull/403406
https://github.com/NixOS/nixpkgs/pull/403405
https://github.com/NixOS/nixpkgs/pull/403098
https://github.com/NixOS/nixpkgs/pull/404041
