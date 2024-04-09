From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Tue, 09 Apr 2024 12:42:25 +0000
Message-ID: <279011.rc1557568767@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1557568767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +  json = pkgs.formats.json { };
> +in
> +{
> +  options.services.gancio = {
> +    enable = lib.mkEnableOption (
> +      lib.mdDoc ''
> +        A shared agenda for local communities.
> +        The first user to register, using `admin` as email, will be the initial gancio instance administrator.

```suggestion
        The first user to register, using `admin` as email, will be the initial gancio instance administrator
```
