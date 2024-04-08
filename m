From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Mon, 08 Apr 2024 12:59:04 +0000
Message-ID: <300794.rc1555804815@nixpkgs.nixlore.dev>
In-Reply-To: <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev> <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#discussion_r1555804815
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +  geodata = {
> +    "geoip.dat" = "${v2ray-geoip}/share/v2ray/geoip.dat";
> +    "geosite.dat" = "${v2ray-domain-list-community}/share/v2ray/geosite.dat";
> +    "geoip.db" = "${sing-geoip}/share/sing-box/geoip.db";
> +    "geosite.db" = fetchurl {
> +      url = "https://github.com/SagerNet/sing-geosite/releases/download/20240331083526/geosite.db";
> +      hash = "sha256-LLLdfOsLN3A69aXEXzSTH8Shc+pWtarHT2qy6zifehk=";
> +    };

Isn't this already packaged?

```suggestion
    "geosite.db" = "${sing-geosite}/share/sing-box/geosite.db";
```
