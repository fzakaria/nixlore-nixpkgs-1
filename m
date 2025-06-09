From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: bugfix postInstall hook and options
Date: Mon, 09 Jun 2025 14:36:40 +0000
Message-ID: <414592.rc2135846652@nixpkgs.nixlore.dev>
In-Reply-To: <414592.patch.51e0229d2dda@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev> <414592.patch.51e0229d2dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592#discussion_r2135846652
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -91,14 +91,14 @@ let
>            type = types.path;
>            default = "/var/lib/drupal/${name}/modules";
>            defaultText = "/var/lib/drupal/<name>/modules";
> -          description = "The location of Drupal modules.";
> +          description = "The location for users to instsall Drupal modules.";

```suggestion
          description = "The location for users to install Drupal modules.";
```
