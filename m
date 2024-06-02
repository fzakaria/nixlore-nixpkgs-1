From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight-pointer: init at 1.1.3
Date: Sun, 02 Jun 2024 12:05:34 +0000
Message-ID: <312321.rc1623396141@nixpkgs.nixlore.dev>
In-Reply-To: <312321.patch.f5bef14d31ed@nixpkgs.nixlore.dev>
References: <312321@nixpkgs.nixlore.dev> <312321.patch.f5bef14d31ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312321#discussion_r1623396141
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-mz9gXAtrtSV0Lapx8xBOPljuF+HRgDaF2DKCDrHXQa8=";
> +  };
> +
> +  buildInputs = [ libX11 libXext xorg.libXi xorg.libXfixes ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp highlight-pointer $out/bin

Use `install` in place of `cp`.
