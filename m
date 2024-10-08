From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rapidfuzz: 3.9.7 -> 3.10.0
Date: Tue, 08 Oct 2024 09:13:56 +0000
Message-ID: <344062.rc1791511928@nixpkgs.nixlore.dev>
In-Reply-To: <344062.patch.c1368113f58b@nixpkgs.nixlore.dev>
References: <344062@nixpkgs.nixlore.dev> <344062.patch.c1368113f58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344062#discussion_r1791511928
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
> @@ -89,7 +89,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Next generation Python CMake adaptor and Python API for plugins";
>      homepage = "https://github.com/scikit-build/scikit-build-core";
> -    changelog = "https://github.com/scikit-build/scikit-build-core/releases/tag/v${version}";
> +    changelog = "https://github.com/scikit-build/scikit-build-core/blob/${src.rev}/docs/changelog.md";

I'm not sure whether we want this change
