From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:10:26 +0000
Message-ID: <348390.rc1896192254@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896192254
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -4,12 +4,10 @@
> [...]
>    substituteAll,
> -  nuget-to-nix,
> -  nixfmt-rfc-style,
> -  nuget-to-json,
>    cacert,
>    fetchNupkg,
>    callPackage,
> +  buildPackages,

Sorry for the dumb question but what's `buildPackages`?
Never saw it being used before
