From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wslay: init at 1.1.1
Date: Sat, 28 Oct 2023 16:10:06 +0000
Message-ID: <263831.rc1375276754@nixpkgs.nixlore.dev>
In-Reply-To: <263831.rc1375015370@nixpkgs.nixlore.dev>
References: <263831@nixpkgs.nixlore.dev> <263831.rc1375015370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263831#discussion_r1375276754
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "release-${version}";
> +    hash = "sha256-xKQGZO5hNzMg+JYKeqOBsu73YO+ucBEOcNhG8iSNYvA=";
> +  };
> +
> +  checkInputs = [ cunit ];
> +  doCheck = true;
> +
> +  nativeBuildInputs = [ cmake ];

> I believe this isn't needed because cmake is added by default.

No.
