From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Sat, 28 Dec 2024 06:44:14 +0000
Message-ID: <366956.rc1898847496@nixpkgs.nixlore.dev>
In-Reply-To: <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev> <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#discussion_r1898847496
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-BBqkNbQ7QjCMfU8yQkiRqV3g9ipjco1XKxR7VYVWhig=";
> +  };
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    undmg ${src}

```suggestion
    undmg "$src"
```
