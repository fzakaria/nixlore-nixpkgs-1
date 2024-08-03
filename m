From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Sat, 03 Aug 2024 17:44:51 +0000
Message-ID: <331355.rc1702852916@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1702850573@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1702850573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1702852916
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -72,52 +65,62 @@ buildDotnetModule rec {
>      libX11
>    ];
>  
> -  executables = [
> -    nexusmods-app.meta.mainProgram
> -  ];
> +  executables = [ meta.mainProgram ];

@SuperSandro2000 

You asked for the same thing in https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698368777, but never explained your reasoning.
