From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 00:05:55 +0000
Message-ID: <331355.rc1699228748@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1699005403@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1699005403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1699228748
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -63,25 +64,28 @@ buildDotnetModule rec {
>      libX11
>    ];
>  
> -  executables = [
> -    nexusmods-app.meta.mainProgram
> -  ];
> +  executables = [ nexusmods-app.meta.mainProgram ];

The `rec` thing sounds good to me too, and we don't have to fix the tests in this PR if it turns into a big project.
