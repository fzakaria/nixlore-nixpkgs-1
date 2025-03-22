From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 10:31:53 +0000
Message-ID: <389975.rc2008742760@nixpkgs.nixlore.dev>
In-Reply-To: <389975.rc2008741508@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.rc2008741508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008742760
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.unittestCheckHook
> +    tree
> +  ];

I don't think `versionCheckProgramArg` is necessary, since `versionCheckHook` also checks for the version in `--help`'s output.
