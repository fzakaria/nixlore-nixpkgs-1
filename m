From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:09:46 +0000
Message-ID: <330708.rc1694346052@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694346052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +        default = false;
> +        description = ''Use mount namespaces instead of coolmount.'';
> +      };
> +
> +      server_name = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = ''External hostname:port of the server running coolwsd. If empty, it's derived from the request (please set it if this doesn't work). May be specified when behind a reverse-proxy or when the hostname is not reachable directly.'';

```suggestion
        description = ''
          External hostname:port of the server running coolwsd.
          If empty, it's derived from the request (please set it if this doesn't work). 
          May be specified when behind a reverse-proxy or when the hostname is not reachable directly.
        '';
```
