From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmpc: 0.7.0 -> 0.8.0 ; skipping one test
Date: Tue, 18 Feb 2025 18:35:53 +0000
Message-ID: <383147.rc1960303165@nixpkgs.nixlore.dev>
In-Reply-To: <383147.patch.cdf6aac5b5ee@nixpkgs.nixlore.dev>
References: <383147@nixpkgs.nixlore.dev> <383147.patch.cdf6aac5b5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383147#discussion_r1960303165
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
> @@ -9,17 +9,22 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-IgkYUl1ccwzFgooqZGxmpJFzACEz3wmblostPsTnzSQ=";
> +    hash = "sha256-RfYaWoVGdeE5y/hkRH+gZgnc0Hrp9V+Pttvjcu3Q14g=";
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-s8aXDDERy4IxUrXVEFMGny5B5HGE8xsi6I+b/HCHc6w=";
> +  cargoHash = "sha256-t4ToIhgrEtFnwKXQh7XXV0qTDkS+xM3o8EctFZPu0dM=";

```suggestion
  cargoHash = "sha256-m25lo7mufGS7m1QSnhYdXMaXfjdqtJ8hVLdbuRsxbKY=";
```
