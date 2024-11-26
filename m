From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:26:33 +0000
Message-ID: <341598.rc1859049301@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859049301
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "259b8a00e2a672ed4a4d09ad660c88b06c5b2a6b"; # Version 0.1.9 + fixed warning
> +    hash = "sha256-N/jfNC55WcbhZtmNfPy9oszntmlz8IhDgitNOaKCdI4=";
> +  };
> +
> +  cargoHash = "sha256-B3FSKV7fVWdZ8r53fUtqZV7tyVVsP9CzwvoDCqfR42M=";
> +
> +  meta = {
> +    description = "Pi-Hole clone written in rust using hickory-dns/trust-dns";

```suggestion
    description = "Pi-Hole clone written in Rust using Hickory DNS";
```
