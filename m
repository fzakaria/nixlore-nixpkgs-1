From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Tue, 06 Feb 2024 13:10:40 +0000
Message-ID: <286284.rc1479756063@nixpkgs.nixlore.dev>
In-Reply-To: <286284.r1865072743@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.r1865072743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1479756063
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20309,6 +20309,8 @@ with pkgs;
>  
>    xcpretty = callPackage ../development/tools/xcpretty { };
>  
> +  xcbeautify = callPackage ../by-name/xc/xcbeautify/package.nix { stdenv = gcc13Stdenv; };
> +

```suggestion
```

You don't need to add packages defined in `/by-name/` to `all-packages.nix`. 

Since you are only unpacking a zip file I assume you don't need to specify `stdenv = gcc13Stdenv;`, right?
