From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 19:14:46 +0000
Message-ID: <327651.rc1679951416@nixpkgs.nixlore.dev>
In-Reply-To: <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1679951416
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
> @@ -1,111 +1,22 @@
> [...]
> -echo "Restoring project..."
> -
> -"@dotnetSdkPath@/bin/dotnet" tool restore
> -cp -r $HOME/.nuget/packages/* $tmp/nuget_pkgs || true
> -
> -runtimeIds=(@runtimeIds@)
> -
> -for rid in "${runtimeIds[@]}"; do

I can't find the equivalent of setting these runtimeIds to all supported systems here, could you point me to it?
