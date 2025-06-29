From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Sun, 29 Jun 2025 15:29:18 +0000
Message-ID: <419494.rc2173796948@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2173796948
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
> @@ -0,0 +1,60 @@
> [...]
> +    environment.etc."dsym/config.ini".source = iniFormat.generate "dsym-config.ini" {
> +      Settings = {
> +      machine_name = cfg.machineName;
> +      dotfile_repo = cfg.dotfileRepo;
> +      dotfile_path = toString cfg.dotfilePath;
> +      dsym_path = toString cfg.dsymPath;
> +    '';
> +  };

```suggestion
  };
  
  meta.maintainers = with lib.maintainers; [
    _0x17
  ];
```
Should also set yourself as a module maintainer
