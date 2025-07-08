From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add soapy remote service
Date: Tue, 08 Jul 2025 13:59:53 +0000
Message-ID: <422724.rc2192617706@nixpkgs.nixlore.dev>
In-Reply-To: <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev> <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724#discussion_r2192617706
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soapy-remote.nix b/nixos/modules/services/misc/soapy-remote.nix
> @@ -0,0 +1,50 @@
> [...]
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Open the defined port in the Firewall";
> +    };
> +  };
> +
> +  config.systemd.services.soapy-remote = lib.mkIf cfg.enable {
> +    description = "SoapyRemote, a Server for streaming SDR data over the Network";

```suggestion
    description = "SoapyRemote server for streaming SDR data over the network";
```
