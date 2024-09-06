From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 13:46:59 +0000
Message-ID: <339953.rc1747156679@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747156679
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -38,12 +33,6 @@ buildDotnetModule rec {
> [...]
>    nugetDeps = ./deps.nix;
>  
> -  runtimeDeps = [
> -    libX11
> -    libICE
> -    libSM
> -    fontconfig
> -  ];

Awesome that we now get these transitively :grin:
