From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-ddns: init package and module
Date: Sat, 05 Jul 2025 18:26:31 +0000
Message-ID: <422757.rc2187550824@nixpkgs.nixlore.dev>
In-Reply-To: <422757.patch.037701508613@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev> <422757.patch.037701508613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757#discussion_r2187550824
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloud-ddns.nix b/nixos/modules/services/networking/cloud-ddns.nix
> @@ -0,0 +1,51 @@
> [...]
> +        This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
> +        converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
> +      '';
> +    };
> +    ipAddr = lib.mkOption {
> +      type = lib.types.str;
> +      default = "0.0.0.0";
> +      description = "bind to ip";

```suggestion
      description = "IP address to bind to.";
```
