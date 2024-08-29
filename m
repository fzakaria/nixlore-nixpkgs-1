From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.8 -> 0.1.10
Date: Thu, 29 Aug 2024 16:32:36 +0000
Message-ID: <338195.rc1736659026@nixpkgs.nixlore.dev>
In-Reply-To: <338195.rc1736543765@nixpkgs.nixlore.dev>
References: <338195@nixpkgs.nixlore.dev> <338195.rc1736543765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338195#discussion_r1736659026
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -55,16 +55,18 @@ let
> [...]
>      repo = "rio";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-NLvCLyIts3NoSqbR9PIhXj3GCeURrBXXv/zVgZecfNQ=";
> +    hash = "sha256-S42is3wqjBvYgysQ6yDUAn7ZEy9xJBmQD/emYAQfCkw=";
>    };
>  
> -  cargoHash = "sha256-TvNmTI3At2ezsdEOd5mAc6uUQXgGP47d0AMVVUUJr/A=";
> +  buildType = "debug";

Oh whoops, I'm adding this only to build it locally. I forgot to remove it afterwards xD Good catch!
