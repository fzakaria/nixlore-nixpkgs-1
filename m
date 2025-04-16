From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igsc: init at 0.9.6
Date: Wed, 16 Apr 2025 16:28:20 +0000
Message-ID: <399062.rc2047307651@nixpkgs.nixlore.dev>
In-Reply-To: <399062.patch.567702bb43bd@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev> <399062.patch.567702bb43bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062#discussion_r2047307651
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DMETEE_LIB_PATH=${metee}/lib"
> +    "-DMETEE_HEADER_PATH=${metee}/include"
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
