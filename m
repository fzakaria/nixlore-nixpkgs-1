From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:23:34 +0000
Message-ID: <273492.rc1422255809@nixpkgs.nixlore.dev>
In-Reply-To: <273492.patch.04d12b95650f@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.patch.04d12b95650f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422255809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgproxy.nix b/nixos/modules/services/networking/cgproxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +            };
> +
> +            enable_gateway = mkOption {
> +              type = types.bool;
> +              default = false;
> +              defaultText = literalExpression "false";
> +              description = lib.mdDoc ''
> +                enable gateway proxy for local devices

```suggestion
                Enable gateway proxy for local devices.
```
