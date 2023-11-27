From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] zfs: default disable zfs_dmu_offset_next_sync to avoid data corruption
Date: Mon, 27 Nov 2023 17:30:40 +0000
Message-ID: <270445.rc1406509158@nixpkgs.nixlore.dev>
In-Reply-To: <270445.patch.9f2dc974c207@nixpkgs.nixlore.dev>
References: <270445@nixpkgs.nixlore.dev> <270445.patch.9f2dc974c207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270445#discussion_r1406509158
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -24,5 +24,14 @@ callPackage ./generic.nix args {
> [...]
> +  ];
> +
> +  tests = [
> +    nixosTests.zfs.installer
> +    nixosTests.zfs.stable
> +  ];
> +
> +  hash = "sha256-2Q/Nhp3YKgMCLPNRNBq5r9U4GeuYlWMWAsjsQy3vFW4=";

```suggestion
  sha256 = "sha256-2Q/Nhp3YKgMCLPNRNBq5r9U4GeuYlWMWAsjsQy3vFW4=";
```

and same below
