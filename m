From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Sun, 16 Mar 2025 16:50:06 +0000
Message-ID: <387636.rc1997660286@nixpkgs.nixlore.dev>
In-Reply-To: <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1997660286
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "zeekstd";
> +    tag = "v${version}";
> +    hash = "sha256-Blyp5GpnytB3S4k6lp2fAwXueaUtXqPW+WLEmFNPZc0=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-bbl0zHxd2HYkctX029mtxDciC2tnPVTlHxYyetmtuw0=";
> +  stripAllList = [ "bin" ];

No need to strip here

```suggestion
```
