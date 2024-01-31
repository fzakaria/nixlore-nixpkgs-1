From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Wed, 31 Jan 2024 10:21:52 +0000
Message-ID: <283768.rc1472609311@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1471549482@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1471549482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1472609311
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,61 @@
> [...]
> -  version = "0.22.0";
> +  version = "unstable-2024-01-26";
>  
>    src = fetchFromGitHub {
> -    owner = "gravitl";
> +    # TODO: switch to upstream after https://github.com/gravitl/netclient/pull/682
> +    #owner = "gravitl";
> +    owner = "nazarewk";

can do that at this point (got everything as much to work as possible), but it's extremely tedious to update whenever code change is required.
