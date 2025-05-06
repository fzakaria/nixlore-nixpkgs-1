From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Tue, 06 May 2025 20:33:12 +0000
Message-ID: <396644.rc2076238823@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2076238823
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    mv ./usr/{lib,share} "$out"
> +    ln -s "$out/lib/pixieditor/LICENSE" "$out/bin/LICENSE"

I don't think linking the license file to the bin folder is something that should be happening?
```suggestion
```
