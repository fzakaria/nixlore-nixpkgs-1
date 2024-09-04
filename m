From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Wed, 04 Sep 2024 14:23:48 +0000
Message-ID: <338373.rc1743904282@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1743670229@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1743670229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1743904282
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      colorama
> +      future
> +      pyotp
> +      qrcode
> +    ]
> +    ++ [ pykeepass-cache ];
> +
> +  doCheck = true;

Removed in de49f62bb87782c9f202b241b123811c20be5fec.
