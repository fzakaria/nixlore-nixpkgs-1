From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:39:24 +0000
Message-ID: <326372.rc1679240376@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679240376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +    ;
> +in
> +{
> +  options = {
> +    services.gotenberg = {
> +      enable = mkEnableOption "Gotenberg, a stateless API for PDF files";
> +
> +      package = mkPackageOption pkgs "Gotenberg" { default = [ "gotenberg" ]; };

```suggestion
      package = mkPackageOption pkgs "gotenberg" { };
```
I think this is how we are supposed to use this option
