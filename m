From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Mon, 17 Jun 2024 22:08:13 +0000
Message-ID: <316730.rc1643480944@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1642824648@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1642824648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1643480944
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mkdir -p "$out/man/man1"
> +    help2man -o "$out/man/man1/asfa.1" "$out/bin/asfa"

Thanks, adjusted.
