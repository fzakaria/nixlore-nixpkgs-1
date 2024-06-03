From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Mon, 03 Jun 2024 12:27:29 +0000
Message-ID: <278570.rc1624370273@nixpkgs.nixlore.dev>
In-Reply-To: <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1624370273
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
> +    hash = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
> +  };
> +
> +  buildInputs = [
> +    libusb1
> +    autoreconfHook
> +  ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
  
  buildInputs = [ libusb1 ];

  strictDeps = true;
```
