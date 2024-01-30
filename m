From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Tue, 30 Jan 2024 16:24:39 +0000
Message-ID: <283768.rc1471549482@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1471549482
X-GitHub-Login: dblsaiko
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

Might be better to have this PR as patches and keep the upstream repo? Not sure what's generally preferred but that's what I usually see.
