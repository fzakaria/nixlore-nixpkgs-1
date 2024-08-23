From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:14:20 +0000
Message-ID: <336824.rc1729415416@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729383572@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729383572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729415416
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -45,6 +45,7 @@ let
>        # If unset, all executables in the projects root will get installed. This may cause bloat!
>        executables ? null,
>        # Packs a project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
> +      dontPublish ? false,

This was meant to be along the lines of `dontUnpack/Build/Install`.
