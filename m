From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 17:52:13 +0000
Message-ID: <387625.rc1986124708@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986124708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +          postOverflows = mkOption {
> +            type = types.submodule {
> +              options = {
> +                s01Whitelist = mkOption {
> +                  type = types.listOf format.type;
> +                  default = [ ];
> +                  description = ''
> +                    A list of stage s01-whitelist specifications. Inside this list, you can specify Postoverflows Whitelists. See <https://docs.crowdsec.net/docs/whitelist/intro> for details.

```suggestion
                    A list of stage s01-whitelist specifications. Inside this list, you can specify Postoverflows Whitelists.
                    See <https://docs.crowdsec.net/docs/whitelist/intro> for details.
```
