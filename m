From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 11 Dec 2024 23:59:52 +0000
Message-ID: <362278.rc1881175545@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1876384550@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1876384550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1881175545
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,6 +12,32 @@
> [...]
>  {
> +  /**
> +    A list of nuget packages.
> +
> +    Should be a list of calls to `fetchNupkg`:
> +
> +    ```nix
> +    { fetchNupkg }:

Done.
