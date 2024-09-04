From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 16:14:55 +0000
Message-ID: <336983.rc1744077163@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1744077163
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,245 @@
> [...]
> +
> +                "/EFI/Linux/${config.system.boot.loader.ukiFile}".source = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
> +              };
> +            repartConfig = {
> +              Type = "esp";
> +              Format = "vfat";
> +              # Minimize = "guess" seems to not work very vell for vfat
> +              # partitons. It's better to set a sensible default instead. The

```suggestion
              # Minimize = "guess" seems to not work very well for vfat
              # partitions. It's better to set a sensible default instead. The
```
