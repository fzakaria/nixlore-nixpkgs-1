From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/juicity: init
Date: Thu, 18 Apr 2024 15:20:04 +0000
Message-ID: <296972.rc1570963044@nixpkgs.nixlore.dev>
In-Reply-To: <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev> <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972#discussion_r1570963044
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/juicity.nix b/nixos/modules/services/networking/juicity.nix
> @@ -0,0 +1,89 @@
> [...]
> +            '';
> +          };
> +          openFirewall = mkOption {
> +            type = with types; nullOr port;
> +            default = null;
> +            description = "Open firewall port";
> +          };
> +          serve = mkEnableOption "Use `juicity-server` instead of `juicity-client` if set `true`";

```suggestion
          serve = mkEnableOption "using `juicity-server` instead of `juicity-client`";
```
`mkEnableOption` is "Whether to enable <...>."
