From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3drive: init at 1.11.2
Date: Sat, 09 Aug 2025 21:42:09 +0000
Message-ID: <376825.rc2264991289@nixpkgs.nixlore.dev>
In-Reply-To: <376825.patch.1caf30c28856@nixpkgs.nixlore.dev>
References: <376825@nixpkgs.nixlore.dev> <376825.patch.1caf30c28856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376825#discussion_r2264991289
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3drive/package.nix b/pkgs/by-name/s3/s3drive/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    patchelf
> +  ];
> +
> +  buildInputs = libs;
> +
> +  unpackPhase = ''
> +    dpkg-deb -x $src .
> +  '';

```suggestion
```
 no need
