From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diagrams: fix add missing pngs
Date: Thu, 26 Jun 2025 14:21:50 +0000
Message-ID: <417585.rc2169197993@nixpkgs.nixlore.dev>
In-Reply-To: <417585.rc2152608308@nixpkgs.nixlore.dev>
References: <417585@nixpkgs.nixlore.dev> <417585.rc2152608308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417585#discussion_r2169197993
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>        url = "https://github.com/mingrammer/diagrams/commit/59b84698b142f5a0998ee9e395df717a1b77e9b2.patch";
>        hash = "sha256-/zV5X4qgHJs+KO9gHyu6LqQ3hB8Zx+BzOFo7K1vQK78=";
>      })
> +    # Fix poetry include, https://github.com/mingrammer/diagrams/pull/1128
> +    (fetchpatch {

Could you make sure that
1. The author will never ask you to modify the change with squashing/force pushing
2. The author will not push to your branch
3. The author will not squash-merge your PR
?

Even if the author assures you that they won't do that, it's part of the process to avoid such things from happening, and we have no responsibility to do your case study.
