From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Wed, 30 Apr 2025 09:33:06 +0000
Message-ID: <402320.rc2068295836@nixpkgs.nixlore.dev>
In-Reply-To: <402320.rc2068209024@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev> <402320.rc2068209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2068295836
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-up/default.nix b/pkgs/applications/version-management/git-up/default.nix
> @@ -20,10 +22,14 @@ pythonPackages.buildPythonApplication rec {
>      poetry-core
>    ];
>  
> +  pythonRelaxDeps = [
> +    "termcolor"
> +  ];

Indeed, it is in its own commit, it unbreaks the `git-up` build.
