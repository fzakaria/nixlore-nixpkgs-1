From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:23:25 +0000
Message-ID: <273492.rc1422255644@nixpkgs.nixlore.dev>
In-Reply-To: <273492.patch.04d12b95650f@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.patch.04d12b95650f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422255644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgproxy.nix b/nixos/modules/services/networking/cgproxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +            };
> +
> +            cgroup_proxy = mkOption {
> +              type = types.listOf types.str;
> +              default = [ ];
> +              defaultText = literalExpression "";
> +              description = lib.mdDoc ''
> +                cgroup array that need to proxy, `/proxy.slice` is preserved

```suggestion
                cgroup array that need to be proxied, `/proxy.slice` is preserved
```
