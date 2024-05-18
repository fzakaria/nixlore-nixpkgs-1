From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Sat, 18 May 2024 22:06:31 +0000
Message-ID: <279011.rc1605903240@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1605903240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,271 @@
> [...]
> +      type = with lib.types; attrsOf (attrsOf (attrsOf str));
> +      default = { };
> +      example = {
> +        en = {
> +          register = {
> +            description = "My new registration page description";
> +          };
> +        };

```suggestion
        en.register.description = "My new registration page description";
```
we can compact the docs a bit here
