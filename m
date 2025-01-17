From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 20:41:55 +0000
Message-ID: <373494.rc1920715517@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1920715517
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,20 +21,34 @@ let
> [...]
>    ];
>  
> -  src = sources.${stdenvNoCC.hostPlatform.system};
> +  source = sources.${stdenvNoCC.hostPlatform.system};
>  
>    appimageContents = appimageTools.extractType2 {
> -    inherit version pname src;
> +    inherit version pname;

```suggestion
    inherit version pname src;
```
