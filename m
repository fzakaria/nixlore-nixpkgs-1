From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 25 Jan 2024 13:36:12 +0000
Message-ID: <265056.rc1466389987@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1466389987
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mouse-actions.nix b/nixos/modules/programs/mouse-actions.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +let
> +  cfg = config.programs.mouse-actions;
> +in
> +  {
> +    options.programs.mouse-actions = {
> +      enable = mkEnableOption ''
> +        Enable mouse-actions udev rules. This is a prerequisite for using mouse-actions without being root.

```suggestion
        mouse-actions udev rules. This is a prerequisite for using mouse-actions without being root.
```
