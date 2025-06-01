From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 20:50:12 +0000
Message-ID: <413001.rc2119581191@nixpkgs.nixlore.dev>
In-Reply-To: <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119581191
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    fmt
> +    hyperscan
> +    opencv
> +    tbb_2021_11
> +  ];
> +
> +  meta = {
> +    description = "A CPU-based DDS encoder optimized for fast batch conversions with high encoding quality. ";

The description should not [start with an article](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes).

```suggestion
    description = "CPU-based DDS encoder optimized for fast batch conversions with high encoding quality";
```
