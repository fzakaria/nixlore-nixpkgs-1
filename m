From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Wed, 31 Jul 2024 19:30:22 +0000
Message-ID: <331355.rc1699005403@nixpkgs.nixlore.dev>
In-Reply-To: <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1699005403
X-GitHub-Login: MattSturgeon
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

@SuperSandro2000 do you still want references to `meta.mainProgram` removed? Should I tackle that in this PR?
