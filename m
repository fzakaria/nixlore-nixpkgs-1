From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 00:07:08 +0000
Message-ID: <269247.rc1432051895@nixpkgs.nixlore.dev>
In-Reply-To: <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432051895
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    seatd
> +    srm-cuarzo
> +    udev
> +    wayland
> +    xorgproto
> +  ];
> +
> +  outputs = ["dev" "out"];

```suggestion
  outputs = [ "dev" "out" ];
```
I don't know why but we like spaces in nixpkgs :shrug:
