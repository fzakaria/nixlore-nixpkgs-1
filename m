From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus: init at 5.7.0
Date: Fri, 24 Nov 2023 16:05:44 +0000
Message-ID: <269477.rc1404497734@nixpkgs.nixlore.dev>
In-Reply-To: <269477.r1748174987@nixpkgs.nixlore.dev>
References: <269477@nixpkgs.nixlore.dev> <269477.r1748174987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269477#discussion_r1404497734
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5496,6 +5496,8 @@ with pkgs;
>  
>    g2o = libsForQt5.callPackage ../development/libraries/g2o { };
>  
> +  gatus = callPackage ../servers/monitoring/gatus { };
> +

```suggestion
```

New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
