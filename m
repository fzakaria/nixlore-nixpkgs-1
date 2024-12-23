From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Mon, 23 Dec 2024 01:20:36 +0000
Message-ID: <363008.rc1895132089@nixpkgs.nixlore.dev>
In-Reply-To: <363008.patch.07271da986a0@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev> <363008.patch.07271da986a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#discussion_r1895132089
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -18,7 +18,7 @@ in
>  assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
>    You must include at least one package, e.g
>          `with dotnetCorePackages; combinePackages [
> -            sdk_6_0 aspnetcore_7_0
> +            sdk_6_0-bin aspnetcore_7_0-bin

Change these to not refer to EOL versions since they're being touched already?
