From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-bindata-assetfs: unstable-2022-04-12 -> unstable-2025-02-01
Date: Sat, 15 Mar 2025 10:12:22 +0000
Message-ID: <383987.rc1996725421@nixpkgs.nixlore.dev>
In-Reply-To: <383987.patch.e9da203ca448@nixpkgs.nixlore.dev>
References: <383987@nixpkgs.nixlore.dev> <383987.patch.e9da203ca448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383987#discussion_r1996725421
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-bindata-assetfs/package.nix b/pkgs/by-name/go/go-bindata-assetfs/package.nix
> @@ -2,17 +2,20 @@
> [...]
> +  go-bindata,
> +  makeWrapper,
>  }:
>  
>  buildGoModule rec {
>    pname = "go-bindata-assetfs";
> -  version = "unstable-2022-04-12";
> +  version = "unstable-2025-02-01";

```suggestion
  version = "0-unstable-2025-02-01";
```
Since recently all versions must start with a digit
