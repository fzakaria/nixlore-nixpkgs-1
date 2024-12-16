From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Mon, 16 Dec 2024 20:09:06 +0000
Message-ID: <348290.rc1887525898@nixpkgs.nixlore.dev>
In-Reply-To: <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1887525898
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,87 @@
> [...]
> +    mkOption
> +    mkPackageOption
> +    types
> +    ;
> +
> +  cfg = config.services.godns;
> +
> +  configFormat = pkgs.formats.yaml { };

For consistency with other modules.
```suggestion
  settingsFormat = pkgs.formats.yaml { };
```
