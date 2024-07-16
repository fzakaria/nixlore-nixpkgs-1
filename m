From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 19:55:27 +0000
Message-ID: <327651.rc1679995674@nixpkgs.nixlore.dev>
In-Reply-To: <327651.rc1679951416@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.rc1679951416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1679995674
X-GitHub-Login: corngood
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

That's here now:

https://github.com/NixOS/nixpkgs/pull/327651/files#diff-85d3cfd845d109ea11a8b1b45fc62bedd5d6f320185b8608ca1da8362c92b69fR193
