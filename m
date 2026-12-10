From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:40:13 +0000
Message-ID: <596440.rc4877329407@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4877329407
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210184013._AF_2MxRwWZYqqhkHToxfUnPTVRZeP1S0T530pdLV8I@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    spirv-headers
> +    tzdb_to_nx
> +    vulkan-headers
> +    vulkan-memory-allocator
> +    vulkan-utility-libraries
> +    xbyak
> +    zlib
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isAarch [
    oaknut
  ];
```
