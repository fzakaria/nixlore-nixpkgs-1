From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Thu, 28 Dec 2023 21:39:47 +0000
Message-ID: <271658.rc1437891521@nixpkgs.nixlore.dev>
In-Reply-To: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1437891521
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # network required
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = ''
> +      A simple Python Pydantic model for Honkai: Star Rail, former clash-meta
> +    '';

```suggestion
    description = "A simple Python Pydantic model for Honkai: Star Rail; former clash-meta";
```
