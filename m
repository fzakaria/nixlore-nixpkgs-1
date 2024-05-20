From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Mon, 20 May 2024 03:15:36 +0000
Message-ID: <305150.rc1606198207@nixpkgs.nixlore.dev>
In-Reply-To: <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r1606198207
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  gcc,
> +}:
> +stdenv.mkDerivation (final: {
> +  pname = "ykushcmd";
> +  version = "1.3.0";
> +
> +  buildInputs = [ libusb1 ];
> +  nativeBuildInputs = [ gcc ];

```suggestion
```

Not needed. `gcc` is already included in stdenv.
