From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add the -lts and -sts aliases to dotnet
Date: Tue, 17 Oct 2023 19:17:32 +0000
Message-ID: <261695.rc1362642767@nixpkgs.nixlore.dev>
In-Reply-To: <261695.patch.426d611a356c@nixpkgs.nixlore.dev>
References: <261695@nixpkgs.nixlore.dev> <261695.patch.426d611a356c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261695#discussion_r1362642767
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -913,9 +913,13 @@ with pkgs;
>    dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
>    dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;

Let's not remove those aliases for now, since that would be a breaking change. Just add the `-sts` and `-lts` ones.
