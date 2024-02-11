From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooftooph: init at 0.5.2
Date: Sun, 11 Feb 2024 01:09:20 +0000
Message-ID: <287874.rc1485401025@nixpkgs.nixlore.dev>
In-Reply-To: <287874.rc1485399092@nixpkgs.nixlore.dev>
References: <287874@nixpkgs.nixlore.dev> <287874.rc1485399092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287874#discussion_r1485401025
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spooftooph/package.nix b/pkgs/by-name/sp/spooftooph/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    bluez
> +    ncurses
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace makefile \
> +      --replace-fail /usr/bin $out/bin
> +  '';

It works. Fixed.
