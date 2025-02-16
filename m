From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.napari*: update and fix
Date: Sun, 16 Feb 2025 13:41:53 +0000
Message-ID: <382536.rc1957329763@nixpkgs.nixlore.dev>
In-Reply-To: <382536.patch.d6e2920b73cb@nixpkgs.nixlore.dev>
References: <382536@nixpkgs.nixlore.dev> <382536.patch.d6e2920b73cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382536#discussion_r1957329763
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-svg/default.nix b/pkgs/development/python-modules/napari-svg/default.nix
> @@ -2,31 +2,28 @@
> [...]
>      repo = "napari-svg";
>      tag = "v${version}";
> -    hash = "sha256-ywN9lUwBFW8zP7ivP7MNTYFbTCcmaZxAuKr056uY68Q=";
> +    hash = "sha256-m3lm+jXUuGr9WCxzo7VyZNcKadLPX2VrCC9obiSvreQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  build-system = [ setuptools-scm ];

```suggestion
  build-system = [
    setuptools
    setuptools-scm
  ];
```
