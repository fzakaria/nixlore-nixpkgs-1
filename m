From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:16:02 +0000
Message-ID: <336824.rc1729416952@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729391152@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729391152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729416952
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
> @@ -25,7 +25,6 @@ runCommandLocal "nuget-to-nix" {
>        curl
>        gnugrep
>        gawk
> -      dotnet-sdk

Yeah, I'm still not sure this is a good idea, but having to override it all over the place seems wrong.
