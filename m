From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Mon, 05 Aug 2024 23:35:56 +0000
Message-ID: <332593.rc1704723337@nixpkgs.nixlore.dev>
In-Reply-To: <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1704723337
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
> @@ -0,0 +1,45 @@
> [...]
> +      example = literalExpression "with pkgs; [ pass gnome-keyring ]";
> +      description = "List of derivations to put in protonmail-bride's path.";
> +    };
> +
> +  };
> +  config = mkIf cfg.enable {
> +    systemd.user.services.protonmail-bridge = {
> +      enable = true;

```suggestion
```
This is enabled by default.
