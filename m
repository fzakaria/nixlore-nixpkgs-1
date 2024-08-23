From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:51:20 +0000
Message-ID: <336824.rc1729448131@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729425180@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729425180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729448131
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -34,6 +35,8 @@ buildDotnetModule rec {
>    projectFile = "src/NexusMods.App/NexusMods.App.csproj";
>    testProjectFile = "NexusMods.App.sln";
>  
> +  buildInputs = [ avalonia ];

Yeah, I've now removed `runtimeDeps`, and everything still seems to work (there's a GUI and it has text).
