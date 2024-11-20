From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Wed, 20 Nov 2024 13:58:47 +0000
Message-ID: <357533.rc1850367346@nixpkgs.nixlore.dev>
In-Reply-To: <357533.r2448701592@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev> <357533.r2448701592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#discussion_r1850367346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15748,6 +15748,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  rundeck = callPackage ../servers/rundeck { };
> +

```suggestion
```
Move package to `pkgs/by-name/ru/rundeck/package.nix`
