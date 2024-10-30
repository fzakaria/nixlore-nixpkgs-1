From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha: init at 0.20.13
Date: Wed, 30 Oct 2024 11:45:22 +0000
Message-ID: <352354.rc1822449228@nixpkgs.nixlore.dev>
In-Reply-To: <352354.patch.1ef53f5fc09b@nixpkgs.nixlore.dev>
References: <352354@nixpkgs.nixlore.dev> <352354.patch.1ef53f5fc09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352354#discussion_r1822449228
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${dbip-country-lite.mmdb} pkg/geoip/geoip.db
> +  '';
> +
> +  patches = [
> +    # Nezha originally used ipinfo.mmdb to provide geoip query feature. 
> +    # Unfortunately, ipinfo.mmdb must be downloaded with token.

```suggestion
    # Nezha originally used ipinfo.mmdb to provide geoip query feature.
    # Unfortunately, ipinfo.mmdb must be downloaded with token.
```
