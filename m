From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Mon, 11 Nov 2024 14:02:11 +0000
Message-ID: <353783.rc1836719675@nixpkgs.nixlore.dev>
In-Reply-To: <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1836719675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -1,32 +1,103 @@
> [...]
> +    yarnConfigHook
> +    yarnBuildHook
> +    yarnInstallHook
> +    # Needed for executing package.json scripts
> +    nodePackages.grunt-cli
> +    pkg-config
> +    (python3.withPackages (ps: with ps; [ distutils ]))
> +    stdenv.cc

Isn't this the default already?
