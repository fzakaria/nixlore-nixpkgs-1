From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.napari*: update and fix
Date: Sun, 16 Feb 2025 13:43:58 +0000
Message-ID: <382536.rc1957330181@nixpkgs.nixlore.dev>
In-Reply-To: <382536.patch.8fb03d916b0c@nixpkgs.nixlore.dev>
References: <382536@nixpkgs.nixlore.dev> <382536.patch.8fb03d916b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382536#discussion_r1957330181
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
> @@ -2,26 +2,27 @@
> [...]
>      owner = "napari";
>      repo = "napari-console";
>      tag = "v${version}";
> -    hash = "sha256-3gOfiPx06G5c4eaLQ5kP45hUr6yw91esznJFacpO66Q=";
> +    hash = "sha256-Hvo9YMDf7CjeGn1kT7m9Y5klH0cD/SWxDQOHkYspGpQ=";
>    };
>  
>    build-system = [ setuptools-scm ];

```suggestion
  build-system = [
    setuptools
    setuptools-scm
  ];
```
