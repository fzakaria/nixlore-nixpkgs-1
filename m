From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.bladeRF: init at 0-unstable-2023-11-20
Date: Wed, 18 Dec 2024 11:25:14 +0000
Message-ID: <345249.rc1890076033@nixpkgs.nixlore.dev>
In-Reply-To: <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
References: <345249@nixpkgs.nixlore.dev> <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345249#discussion_r1890076033
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/bladeRF/default.nix b/pkgs/development/gnuradio-modules/bladeRF/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      python.pkgs.mako
> +      python.pkgs.pygccxml
> +    ];
> +
> +  meta = {
> +    description = "GNU Radio source and sink blocks for bladeRF devices";
> +    homepage = "https://github.com/Nuand/gr-bladeRF";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
See e.g. https://github.com/Nuand/gr-bladeRF/blob/main/lib/sink_impl.cc#L5
