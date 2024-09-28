From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 28 Sep 2024 22:03:32 +0000
Message-ID: <318727.rc1779806961@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779806961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -96,6 +130,17 @@ in
> [...]
>  
> +    seahubAddress = lib.mkOption {
> +      type = types.singleLineStr;
> +      default = "unix:/run/seahub/gunicorn.sock";
> +      example = "[::1]:8083";
> +      description = ''
> +        Which address to bind the seahub server to, of the form:
> +        HOST, HOST:PORT, unix:PATH.

```suggestion
        - HOST
        - HOST:PORT
        - unix:PATH.
```
