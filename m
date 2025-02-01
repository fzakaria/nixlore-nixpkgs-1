From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: link related packages in cfg.package
Date: Sat, 01 Feb 2025 21:18:35 +0000
Message-ID: <378070.rc1938347496@nixpkgs.nixlore.dev>
In-Reply-To: <378070.patch.059f3a763e18@nixpkgs.nixlore.dev>
References: <378070@nixpkgs.nixlore.dev> <378070.patch.059f3a763e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378070#discussion_r1938347496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -655,6 +655,16 @@ in
> [...]
>          '';
> +        relatedPackages = [
> +          "angie"
> +          "angieQuic"
> +          "nginxStable"
> +          "nginxMainline"
> +          "nginxQuic"
> +          "nginxShibboleth"

```suggestion
          "nginxStable"
          "nginxMainline"
```
I would omit the packages that are just overrides of others with extra modules
