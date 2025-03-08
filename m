From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 17:51:58 +0000
Message-ID: <387625.rc1986124687@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986124687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +          parsers = mkOption {
> +            type = types.submodule {
> +              options = {
> +                s00Raw = mkOption {
> +                  type = types.listOf format.type;
> +                  default = [ ];
> +                  description = ''
> +                    A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway. See <https://docs.crowdsec.net/docs/parsers/intro> for details.

```suggestion
                    A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway.
                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.
```
