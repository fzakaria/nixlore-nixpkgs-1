From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarif-converter: init at 0.9.4
Date: Thu, 24 Apr 2025 03:56:18 +0000
Message-ID: <400882.rc2057431423@nixpkgs.nixlore.dev>
In-Reply-To: <400882.patch.df948434d7a9@nixpkgs.nixlore.dev>
References: <400882@nixpkgs.nixlore.dev> <400882.patch.df948434d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400882#discussion_r2057431423
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarif-converter/package.nix b/pkgs/by-name/sa/sarif-converter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-vK+HhHlFWoWIrDEZzfRoqtJ3vKp0f4b8l8+LBlZuBJU=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

consider adding versions so that versionCheckHook works like here?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tr/trojan-go/package.nix#L23-L24
