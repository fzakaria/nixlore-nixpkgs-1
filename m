From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.8.1 -> 1.8.8
Date: Fri, 16 Feb 2024 19:06:46 +0000
Message-ID: <264104.rc1492882132@nixpkgs.nixlore.dev>
In-Reply-To: <264104.patch.31deaa7d3d47@nixpkgs.nixlore.dev>
References: <264104@nixpkgs.nixlore.dev> <264104.patch.31deaa7d3d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264104#discussion_r1492882132
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -38,7 +39,7 @@ python3Packages.buildPythonApplication rec {
>      ruamel-yaml
>      requests
>      setuptools
> -  ];
> +  ] ++ lib.optional withApprise apprise;

See above remark about optional dependencies.
```suggestion
  ];
```
