From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jupyter-server-fileid: 0.9.2 -> 0.9.3
Date: Fri, 06 Sep 2024 19:25:07 +0000
Message-ID: <340155.rc1747617108@nixpkgs.nixlore.dev>
In-Reply-To: <340155.patch.24766d69d60b@nixpkgs.nixlore.dev>
References: <340155@nixpkgs.nixlore.dev> <340155.patch.24766d69d60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340155#discussion_r1747617108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "jupyter-server";
>      repo = "jupyter_server_fileid";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-ApCDBVjJqpkC5FGEjU/LxwWBunTkL6i5Ki85M6MMLE0=";
> +    hash = "sha256-ob7hnqU7GdaDHEPF7+gwkmsboKZgiiLzzwxbBUwYHYo=";
>    };
>  
>    nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
