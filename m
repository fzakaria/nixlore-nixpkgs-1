From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 01:18:07 +0000
Message-ID: <309573.rc1597774203@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1597774203
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +      package = mkOption {
> +        default = pkgs.wazuh;
> +        defaultText = literalExpression "pkgs.wazuh";
> +        type = types.package;
> +        description = ''
> +        The Wazuh package to use.
> +        '';

Style nit: add indentation here and in other places.
```suggestion
        description = ''
          The Wazuh package to use.
        '';
```
