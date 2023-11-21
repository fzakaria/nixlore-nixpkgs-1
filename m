From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosimports: init at 0.3.8
Date: Tue, 21 Nov 2023 07:10:35 +0000
Message-ID: <268867.rc1400112516@nixpkgs.nixlore.dev>
In-Reply-To: <268867@nixpkgs.nixlore.dev>
References: <268867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268867#discussion_r1400112516
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28434,6 +28434,8 @@ with pkgs;
>  
>    gotools = callPackage ../development/tools/gotools { };
>  
> +  gosimports = callPackage ../development/tools/gosimports { };


```suggestion
```

The package should be placed under the new `pkgs/by-name/so/some-example/package.nix` hierarchy 😊
