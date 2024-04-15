From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Mon, 15 Apr 2024 13:59:32 +0000
Message-ID: <279011.rc1565848849@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1565848849
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +    || (lib.hasSuffix ".local" cfg.hostName)
> +    || (lib.hasSuffix ".localhost" cfg.hostName);
> +  json = pkgs.formats.json { };
> +in
> +{
> +  options.services.gancio = {
> +    enable = lib.mkEnableOption (
> +      lib.mdDoc ''

```suggestion
      ''
```

`lib.mdDoc` has been removed from nixpkgs; please remove all usages.
