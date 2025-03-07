From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/umurmur: init
Date: Fri, 07 Mar 2025 06:19:01 +0000
Message-ID: <387580.rc1984515101@nixpkgs.nixlore.dev>
In-Reply-To: <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
References: <387580@nixpkgs.nixlore.dev> <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387580#discussion_r1984515101
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
> @@ -0,0 +1,238 @@
> [...]
> +            };
> +
> +            bindaddr = lib.mkOption {
> +              type = lib.types.str;
> +              default = "0.0.0.0";
> +              description = "Host to bind to. Defaults binding on all addresses.";
> +            };
> +

```suggestion

            bindaddr6 = lib.mkOption {
              type = lib.types.str;
              default = "::";
              description = "IPv6 address to bind to. Defaults binding on all addresses.";
            };

```
