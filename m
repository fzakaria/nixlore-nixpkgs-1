From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 28 Sep 2024 22:03:56 +0000
Message-ID: <318727.rc1779807063@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779807063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -107,25 +152,87 @@ in
> [...]
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "${seafRoot}/data";
> +      description = "Path in which to store user data";
> +    };
> +
> +    gc = {
> +      enable = mkEnableOption "automatic garbage collection on stored data blocks.";

```suggestion
      enable = mkEnableOption "automatic garbage collection on stored data blocks";
```
