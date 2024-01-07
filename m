From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exiflooter: init at 1.0.0
Date: Sun, 07 Jan 2024 12:48:06 +0000
Message-ID: <279360.rc1443999440@nixpkgs.nixlore.dev>
In-Reply-To: <279360.patch.4cf306e18d94@nixpkgs.nixlore.dev>
References: <279360@nixpkgs.nixlore.dev> <279360.patch.4cf306e18d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279360#discussion_r1443999440
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiflooter/package.nix b/pkgs/by-name/ex/exiflooter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-uV7O2H3gPQ+kFdEHLgM+v+TXn+87QfFwOAEQpnKQIQk=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "ExifLooter finds geolocation on all image urls and directories also integrates with OpenStreetMap";

```suggestion
    description = "Finds geolocation on all image urls and directories";
```
