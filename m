From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Sat, 16 Mar 2024 17:12:59 +0000
Message-ID: <294469.rc1527203426@nixpkgs.nixlore.dev>
In-Reply-To: <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev> <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#discussion_r1527203426
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
> @@ -0,0 +1,147 @@
> [...]
> +    ;
> +in
> +{
> +  options = {
> +    services.gatus = {
> +      enable = mkEnableOption (mdDoc "Gatus");
> +
> +      package = mkPackageOptionMD pkgs "gatus" { };

I think you can replace it with: 

```suggestion
      package = mkPackageOption pkgs "gatus" { };
```
