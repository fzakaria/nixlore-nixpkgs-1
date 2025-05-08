From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: fix build
Date: Thu, 08 May 2025 09:35:23 +0000
Message-ID: <404607.rc2079318845@nixpkgs.nixlore.dev>
In-Reply-To: <404607.rc2075269539@nixpkgs.nixlore.dev>
References: <404607@nixpkgs.nixlore.dev> <404607.rc2075269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404607#discussion_r2079318845
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripe-atlas-tools/package.nix b/pkgs/by-name/ri/ripe-atlas-tools/package.nix
> @@ -59,6 +59,8 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    disabledTests = [
> +    # Disable this test because on Python >= 3.12 it fails due to argparse changes https://github.com/python/cpython/pull/124578

Documented in https://github.com/RIPE-NCC/ripe-atlas-tools/pull/248.
