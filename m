From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/drupal: init
Date: Mon, 01 Jul 2024 20:21:33 +0000
Message-ID: <323802.rc1661502653@nixpkgs.nixlore.dev>
In-Reply-To: <323802.patch.ff410b6a5fc0@nixpkgs.nixlore.dev>
References: <323802@nixpkgs.nixlore.dev> <323802.patch.ff410b6a5fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323802#discussion_r1661502653
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -0,0 +1,211 @@
> [...]
> +      };
> +    };
> +in
> +{
> +  options = {
> +    services.drupal = {
> +      enable = mkEnableOption "drupal";
> +      package = mkPackageOption pkgs "drupal";

Should fix the current ofborg error

```suggestion
      package = mkPackageOption pkgs "drupal" { };
```
