From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 05 Jul 2025 15:34:54 +0000
Message-ID: <416148.rc2187378659@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2187378659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,590 @@
> [...]
> +        type = with lib.types; nullOr str;
> +        default = null;
> +        description = ''
> +          Your base fully qualified domain name (without any subdomains).
> +        '';
> +        example = "example.com";
> +      };
> +      dashboardDomain = lib.mkOption {

```suggestion
      };

      dashboardDomain = lib.mkOption {
```
Nit, add a blank line between each option declaration.
