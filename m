From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm4tools: init at 0.1.3
Date: Sun, 27 Oct 2024 12:52:13 +0000
Message-ID: <348944.rc1818083514@nixpkgs.nixlore.dev>
In-Reply-To: <348944.patch.7a85a3efe24e@nixpkgs.nixlore.dev>
References: <348944@nixpkgs.nixlore.dev> <348944.patch.7a85a3efe24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348944#discussion_r1818083514
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4tools/package.nix b/pkgs/by-name/lm/lm4tools/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libusb
> +    pkg-config
> +  ];
> +  # buildInputs = [ libusb ];

```suggestion
  buildInputs = [ libusb1 ];
```
