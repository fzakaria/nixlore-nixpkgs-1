From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sat, 06 Apr 2024 20:17:06 +0000
Message-ID: <301890.rc1554664156@nixpkgs.nixlore.dev>
In-Reply-To: <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev> <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#discussion_r1554664156
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    udev
> +  ];
> +
> +  cargoSha256 = "sha256-dpdd4Yr92DrKeKrXx/OBkUQVo+bCNr+9VwXI7tvLAaU=";
> +
> +  meta = with lib; {
> +    description = "Linker Proxy: a simple tool to forward linker arguments to the actual linker executable";
> +    homepage = "https://github.com/esp-rs/embuild/tree/v0.31.4/ldproxy";

```suggestion
    homepage = "https://github.com/esp-rs/embuild/tree/v${version}/ldproxy";
```
