From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:43:09 +0000
Message-ID: <387625.rc1984023684@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984023684
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +              }
> +            ];
> +            default = [ ];
> +          };
> +          notifications = mkOption {
> +            type = types.listOf format.type;
> +            description = ''
> +              A list of notifications to enable and use in your profiles. Note that for now, only the plugins shipped by default with Crowdsec are supported. See <https://docs.crowdsec.net/docs/notification_plugins/intro> for details.

```suggestion
              A list of notifications to enable and use in your profiles. Note that for now, only the plugins shipped by default with CrowdSec are supported. See <https://docs.crowdsec.net/docs/notification_plugins/intro> for details.
```
