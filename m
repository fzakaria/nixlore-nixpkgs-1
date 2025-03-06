From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:35:59 +0000
Message-ID: <387625.rc1984015759@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984015759
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +            example = [ "crowdsecurity/linux" ];
> +          };
> +
> +          scenarios = mkOption {
> +            type = types.listOf types.str;
> +            default = [ ];
> +            description = ''List of hub scenarios to install'';
> +            example = [ "LePresidente/authelia-bf" ];

```suggestion
            example = [ "crowdsecurity/ssh-bf" ];
```
Should probably use an official scenario for an example.
Alternative could be "crowdsecurity/http-bf-wordpress_bf" from the docs but I thought ssh-bf would be more relevant to most people
