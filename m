From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] distant: init at 0.20.0
Date: Mon, 25 Nov 2024 14:59:35 +0000
Message-ID: <358612.rc1856766663@nixpkgs.nixlore.dev>
In-Reply-To: <358612.patch.7a8594b9e0cb@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev> <358612.patch.7a8594b9e0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612#discussion_r1856766663
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkg-config
> +    perl
> +  ];
> +  buildInputs = [ openssl ];
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Distant - A fast, secure remote development tool";

```suggestion
    description = "Fast, secure remote development tool";
```
