From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim-unwrapped: 0.12.7 -> 0.13.0
Date: Fri, 11 Dec 2026 17:40:03 +0000
Message-ID: <599971.rc4891495793@nixpkgs.nixlore.dev>
In-Reply-To: <599971.patch.e75353cdbbf3@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev> <599971.patch.e75353cdbbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971#discussion_r4891495793
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211174003.Vk2qXDKUWZeX-ucZ_5iAO2UR9LYmY9frXh__L9LcvnE@z>

> diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
> @@ -54,10 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    # filter out one test that fails in the sandbox of nix or with neovim v0.10
>    # or on macOS
> +  # Also, since neovim 0.13.0: https://github.com/teamtype/teamtype/issues/572

This is a file for nvimpager, not teamtype
```suggestion
```
