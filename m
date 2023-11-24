From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcli: init at 2.0.0
Date: Fri, 24 Nov 2023 23:34:56 +0000
Message-ID: <269666.rc1404676395@nixpkgs.nixlore.dev>
In-Reply-To: <269666@nixpkgs.nixlore.dev>
References: <269666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269666#discussion_r1404676395
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2229,6 +2229,8 @@ with pkgs;
>  
>    diff-so-fancy = callPackage ../applications/version-management/diff-so-fancy { };
>  
> +  gcli = callPackage ../applications/version-management/gcli { };

The program should be on the `pkgs/by-name/so/some-example/package.nix` hierarchy, as it is the new preferred way of adding packages.
```suggestion
```
