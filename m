From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 15:05:20 +0000
Message-ID: <266267.rc1386770273@nixpkgs.nixlore.dev>
In-Reply-To: <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386770273
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5092,6 +5092,8 @@ self: super: with self; {
>  
>    htmllaundry = callPackage ../development/python-modules/htmllaundry { };
>  
> +  htmllistparse = callPackage ../development/python-modules/htmllistparse { };
> +

```suggestion
```

The package should be placed under the `pkgs/by-name/so/some-example/package.nix`hierarchy as it is the new preferred way for adding packages.
