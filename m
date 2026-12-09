From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: add listen address option
Date: Wed, 09 Dec 2026 13:31:05 +0000
Message-ID: <415157.rc4857226761@nixpkgs.nixlore.dev>
In-Reply-To: <415157.patch.2f77515aa0ff@nixpkgs.nixlore.dev>
References: <415157@nixpkgs.nixlore.dev> <415157.patch.2f77515aa0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415157#discussion_r4857226761
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -22,6 +22,12 @@ in
>          description = "Open ports in the firewall for Homepage.";
>        };
>  
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "localhost";
> +        description = "Host name or address for Homepage to bind to.

```suggestion
        description = "Host name or address for Homepage to bind to.";
```
