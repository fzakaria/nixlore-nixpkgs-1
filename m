From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Thu, 07 Mar 2024 21:05:50 +0000
Message-ID: <286134.rc1516822517@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.af3f6302b04f@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.af3f6302b04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1516822517
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1277,4 +1277,43 @@ mapAliases ({
> [...]
> +
> +  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0;
> +  dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
> +  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;

Should we add warnings for people to move on from these to the correct attributes?

I believe our wish long-term is to remove these (e.g. when .NET 6 becomes EOL).
