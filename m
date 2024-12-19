From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Thu, 19 Dec 2024 18:56:18 +0000
Message-ID: <348290.rc1892997769@nixpkgs.nixlore.dev>
In-Reply-To: <348290.rc1887535801@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.rc1887535801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1892997769
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,87 @@
> [...]
> +        with secrets, consider using [sops-nix templates][1].
> +
> +        [1]: https://github.com/Mic92/sops-nix?tab=readme-ov-file#templates
> +      '';
> +      type = types.nullOr types.path;
> +    };
> +
> +    additionalRestartTriggers = mkOption {

So sorry for the delay, as you can see here:
https://github.com/michaelvanstraten/systems/blob/8c016034f3028573c04340ea599cad378595fffe/modules/nixos/personal-cloud.nix#L8-L10
with `sops.nix` the content of the template changes when the template changes.
