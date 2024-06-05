From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update mypy to version 1.10.0
Date: Wed, 05 Jun 2024 23:55:35 +0000
Message-ID: <317301.rc1628571167@nixpkgs.nixlore.dev>
In-Reply-To: <317301.patch.e6b776ccb017@nixpkgs.nixlore.dev>
References: <317301@nixpkgs.nixlore.dev> <317301.patch.e6b776ccb017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317301#discussion_r1628571167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/cwltool/default.nix b/pkgs/applications/science/misc/cwltool/default.nix
> @@ -24,7 +24,6 @@ python3.pkgs.buildPythonApplication rec {
>        --replace '"schema-salad >= 8.4.20230426093816, < 9",' "" \
>        --replace "PYTEST_RUNNER + " ""
>      substituteInPlace pyproject.toml \
> -      --replace "mypy==1.8.0" "mypy" \
>        --replace "ruamel.yaml>=0.16.0,<0.18" "ruamel.yaml"

Those should be updated to --replace-fail
