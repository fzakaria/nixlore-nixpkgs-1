From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Sat, 08 Feb 2025 15:42:37 +0000
Message-ID: <380045.rc1947847733@nixpkgs.nixlore.dev>
In-Reply-To: <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev> <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#discussion_r1947847733
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -69,8 +100,8 @@ buildDotnetModule {
>  
>    runtimeDeps = [ sqlite ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0-bin;
> -  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0-bin;

Hm, can we use source-built sdk/runtimes for Sonarr (i.e. drop `-bin` suffix, see also #363008)?
