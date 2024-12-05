From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Thu, 05 Dec 2024 08:50:03 +0000
Message-ID: <362006.rc1870926184@nixpkgs.nixlore.dev>
In-Reply-To: <362006.patch.4e62d6fd5a9f@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.patch.4e62d6fd5a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1870926184
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +}:
> +let
> +  commit = "500493c154652d6986a34b341e98df244ae1ad0d";
> +in
> +buildGoModule rec {
> +  pname = "luci-go";
> +  version = "20241031";

```suggestion
  version = "0-unstable-2024-10-31";
```

If not a tag or a real version
