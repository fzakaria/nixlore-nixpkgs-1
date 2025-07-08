From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add soapy remote service
Date: Tue, 08 Jul 2025 14:00:19 +0000
Message-ID: <422724.rc2192618902@nixpkgs.nixlore.dev>
In-Reply-To: <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev> <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724#discussion_r2192618902
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soapy-remote.nix b/nixos/modules/services/misc/soapy-remote.nix
> @@ -0,0 +1,50 @@
> [...]
> +      type = lib.types.port;
> +      default = 55132;
> +      description = "Port of the Server";
> +    };
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Open the defined port in the Firewall";

```suggestion
      description = "Open the defined port in the firewall";
```
