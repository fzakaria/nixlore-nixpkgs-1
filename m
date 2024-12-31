From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Tue, 31 Dec 2024 17:10:47 +0000
Message-ID: <320917.rc1900202558@nixpkgs.nixlore.dev>
In-Reply-To: <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev> <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#discussion_r1900202558
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zram-as-tmp.nix b/nixos/modules/system/boot/zram-as-tmp.nix
> @@ -0,0 +1,96 @@
> [...]
> +            The compression algorithm to use for the zram device,
> +            or leave unspecified to keep the kernel default.
> +
> +            See: https://github.com/systemd/zram-generator/blob/main/zram-generator.conf.example
> +          '';
> +        };
> +
> +        fs-type = mkOption {

```suggestion
        fs-type = lib.mkOption {
```
