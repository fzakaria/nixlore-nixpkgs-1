From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clash-verge: harden systemd service; nixos/clash-verge: readd tunMode
Date: Sun, 04 May 2025 13:18:45 +0000
Message-ID: <402545.rc2072616360@nixpkgs.nixlore.dev>
In-Reply-To: <402545.patch.edf880979370@nixpkgs.nixlore.dev>
References: <402545@nixpkgs.nixlore.dev> <402545.patch.edf880979370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402545#discussion_r2072616360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -23,6 +20,8 @@
>        default = pkgs.clash-verge-rev;
>        defaultText = lib.literalExpression "pkgs.clash-verge-rev";
>      };
> +    serviceMode = lib.mkEnableOption "Service Mode";
> +    tunMode = lib.mkEnableOption "Setcap for TUN Mode. DNS settings won't work on this way.";

```suggestion
    tunMode = lib.mkEnableOption "Setcap for TUN Mode. DNS settings won't work on this way";
```
