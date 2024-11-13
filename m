From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Wed, 13 Nov 2024 12:22:05 +0000
Message-ID: <277773.rc1840171366@nixpkgs.nixlore.dev>
In-Reply-To: <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev> <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#discussion_r1840171366
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      glibcLocales
> +      libxml2
> +      libxml2Python
> +      packaging
> +      pkg-config
> +      tesseract5
> +    ]
> +    ++ lib.optionals withCuneiform cuneiform

All `optionals` should probably be `optional`.
