From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Sat, 24 Aug 2024 21:47:40 +0000
Message-ID: <336611.rc1730148617@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1730027994@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1730027994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1730148617
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -53,6 +69,8 @@ lib.makeOverridable(
>            '';
>  
>            installPhase = ''
> +            runHook preInstall

Moved to https://github.com/NixOS/nixpkgs/pull/337096
