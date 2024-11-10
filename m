From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttysvr: init at 0.3.3
Date: Sun, 10 Nov 2024 22:23:17 +0000
Message-ID: <347166.rc1835798552@nixpkgs.nixlore.dev>
In-Reply-To: <347166.patch.fdd3f0bd8d3c@nixpkgs.nixlore.dev>
References: <347166@nixpkgs.nixlore.dev> <347166.patch.fdd3f0bd8d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347166#discussion_r1835798552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttysvr/package.nix b/pkgs/by-name/tt/ttysvr/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-qUwnx+hwd3PRzz1TlQzPAppj6aTZZpTG2e5cBaA3zZI=";
> +  };
> +  cargoHash = "sha256-kIE8+FUS3i8Ulkj35lO1iRmFx5x+r89THVuzNzAv6tE=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [

```suggestion
  ];

  buildInputs = [
```
