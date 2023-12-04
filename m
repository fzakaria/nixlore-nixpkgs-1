From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Mon, 04 Dec 2023 10:53:05 +0000
Message-ID: <269726.rc1413700065@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1413700065
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        package = lib.mkPackageOptionMD pkgs "flood" { };
> +
> +        baseUrl = lib.mkOption {
> +          type = lib.types.str;
> +          default = "/";
> +          description = lib.mdDoc ''
> +            This URI will prefix all of Flood's HTTP requests

```suggestion
            This URI will prefix all of Flood's HTTP requests.
```

Please also add that to all `mkOption` description fields.
