From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 21:43:13 +0000
Message-ID: <399627.rc2051157901@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051157901
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,135 @@
> [...]
> +            };
> +
> +            use_external_ip = lib.mkOption {
> +              type = lib.types.bool;
> +              default = false;
> +              description = ''
> +                When set to true, attempts to discover the host's public IP via STUN.
> +                This is useful for cloud environments such as AWS & Google where hosts have an internal IP that maps to an external one

```suggestion
                This is useful for cloud environments such as AWS & Google where hosts have an internal IP that maps to an external one.
```
