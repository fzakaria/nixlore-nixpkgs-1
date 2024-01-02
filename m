From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Tue, 02 Jan 2024 22:14:18 +0000
Message-ID: <277220.rc1439909294@nixpkgs.nixlore.dev>
In-Reply-To: <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1439909294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -1,33 +1,70 @@
> [...]
> +      };
> +
> +      configDir = mkOption {
> +        type = path;
> +        default = "${cfg.dataDir}/config";
> +        defaultText = "\${cfg.dataDir}/config";
> +        description = mdDoc ''
> +          directory containing the server configuration files.

```suggestion
          Directory containing the server configuration files.
```
Sentences start with a capital letter. Same applies to the next descriptions.
