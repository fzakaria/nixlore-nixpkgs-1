From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: fix build
Date: Tue, 06 May 2025 11:31:43 +0000
Message-ID: <404607.rc2075269539@nixpkgs.nixlore.dev>
In-Reply-To: <404607.patch.b066ab37f96b@nixpkgs.nixlore.dev>
References: <404607@nixpkgs.nixlore.dev> <404607.patch.b066ab37f96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404607#discussion_r2075269539
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripe-atlas-tools/package.nix b/pkgs/by-name/ri/ripe-atlas-tools/package.nix
> @@ -59,6 +59,8 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    disabledTests = [
> +    # Disable this test because on Python >= 3.12 it fails due to argparse changes https://github.com/python/cpython/pull/124578

Can you open an issue to upstream to ask them to fix this as well?
