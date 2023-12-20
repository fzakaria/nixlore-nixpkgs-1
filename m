From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 00:13:09 +0000
Message-ID: <269247.rc1432054559@nixpkgs.nixlore.dev>
In-Reply-To: <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432054559
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  mesa,
> +  pixman,
> +  seatd,
> +  srm-cuarzo,
> +  udev,
> +  wayland,
> +  xorgproto,
> +}:

this is quite nitpicky and since we should get a formatter soon feel free to ignore it but our style guide says that the `,` should be at the start of the line as described in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax `Function formal arguments are written as`
