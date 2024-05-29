From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 09:42:40 +0000
Message-ID: <314440.rc1618578678@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1618578678
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,523 @@
> [...]
> +          '';
> +          description = ''
> +            With this option, you can customize an nginx virtual host which already has sensible defaults for `radicle-httpd`.
> +            Set to {} if you do not need any customization to the virtual host.
> +            If enabled, then by default, the {option}`serverName` is
> +            `radicle-''${config.networking.hostName}.''${config.networking.domain}`,
> +            SSL is active, and certificates are acquired via ACME.
> +            If this is set to null (the default), no nginx virtualHost will be configured.

```suggestion
            If this is set to `null` (the default), no nginx virtual host will be configured.
```
