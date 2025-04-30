From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Wed, 30 Apr 2025 08:58:55 +0000
Message-ID: <402320.rc2068209024@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2068209024
X-GitHub-Login: r-vdp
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

This seems unrelated to this PR?
