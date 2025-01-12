From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-zigbuild, cargo-lambda: unpin zig_0_12
Date: Sun, 12 Jan 2025 15:26:28 +0000
Message-ID: <373138.rc1912475946@nixpkgs.nixlore.dev>
In-Reply-To: <373138.patch.4ee8874c17d8@nixpkgs.nixlore.dev>
References: <373138@nixpkgs.nixlore.dev> <373138.patch.4ee8874c17d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373138#discussion_r1912475946
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6773,7 +6773,7 @@ with pkgs;
>    };
>  
>    cargo-zigbuild = callPackage ../development/tools/rust/cargo-zigbuild {
> -    zig = buildPackages.zig_0_12;
> +    zig = buildPackages.zig;

```suggestion
```
