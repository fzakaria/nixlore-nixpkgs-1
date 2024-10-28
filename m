From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Mon, 28 Oct 2024 08:46:11 +0000
Message-ID: <351767.rc1818586838@nixpkgs.nixlore.dev>
In-Reply-To: <351767.rc1818294424@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.rc1818294424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1818586838
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub

Yes its avilable in `nix-shell` from the root of nixpkgs as `nixfmt 'path/to/file' `
You dont want to run it globally, only on your new/changed files
