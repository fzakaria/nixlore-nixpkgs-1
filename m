From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:25:18 +0000
Message-ID: <336824.rc1729425180@nixpkgs.nixlore.dev>
In-Reply-To: <336824.patch.57f1e66e2ca8@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.patch.57f1e66e2ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729425180
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -34,6 +35,8 @@ buildDotnetModule rec {
>    projectFile = "src/NexusMods.App/NexusMods.App.csproj";
>    testProjectFile = "NexusMods.App.sln";
>  
> +  buildInputs = [ avalonia ];

Does this mean other deps listed in this package can be dropped, and instead be depended on transitively?
