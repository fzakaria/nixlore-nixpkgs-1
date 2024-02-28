From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Wed, 28 Feb 2024 13:06:20 +0000
Message-ID: <286522.rc1505934867@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1505934867
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    libmtp
> +    libimobiledevice
> +    gperf
> +    libtirpc
> +    openexr
> +    taglib
> +    libappimage
> +  ];

```suggestion
    taglib
    libappimage
    libX11
    libXcursor
  ];
```

See https://github.com/NixOS/nixpkgs/pull/243816
