From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-bindata-assetfs: unstable-2022-04-12 -> unstable-2025-02-01
Date: Sat, 15 Mar 2025 10:14:53 +0000
Message-ID: <383987.rc1996729051@nixpkgs.nixlore.dev>
In-Reply-To: <383987.rc1996727663@nixpkgs.nixlore.dev>
References: <383987@nixpkgs.nixlore.dev> <383987.rc1996727663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383987#discussion_r1996729051
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-bindata-assetfs/package.nix b/pkgs/by-name/go/go-bindata-assetfs/package.nix
> @@ -2,17 +2,20 @@
> [...]
>  }:
>  
>  buildGoModule rec {
>    pname = "go-bindata-assetfs";
> -  version = "unstable-2022-04-12";
> +  version = "unstable-2025-02-01";
>  
>    src = fetchFromGitHub {

Actually it is just the change on the line below, it needs to be reverted.
