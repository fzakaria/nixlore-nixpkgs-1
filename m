From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 22:39:30 +0000
Message-ID: <327475.rc1678469678@nixpkgs.nixlore.dev>
In-Reply-To: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678469678
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -31,7 +32,7 @@ for index in "${sources[@]}"; do
>          continue
>      fi
>  
> -    remote_sources+=($index)
> +    remote_sources+=("$index")

Unrelated Shellcheck fix.
