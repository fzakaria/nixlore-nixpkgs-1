From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlog: init at 0.29.2
Date: Sun, 19 Nov 2023 14:54:36 +0000
Message-ID: <268418.rc1398415810@nixpkgs.nixlore.dev>
In-Reply-To: <268418.patch.25c7520b7378@nixpkgs.nixlore.dev>
References: <268418@nixpkgs.nixlore.dev> <268418.patch.25c7520b7378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268418#discussion_r1398415810
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12493,6 +12493,8 @@ with pkgs;
>  
>    qlcplus = libsForQt5.callPackage ../applications/misc/qlcplus { };
>  
> +  qlog = qt6Packages.callPackage ../applications/radio/qlog { };
> +

```suggestion
```
New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
