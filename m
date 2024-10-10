From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 16:48:24 +0000
Message-ID: <334482.rc1795797364@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795797364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +  ...
> +}:
> +let
> +  inherit (lib) mkIf types;
> +  inherit (lib.lists) optionals;
> +  inherit (lib.attrsets) optionalAttrs;
> +  inherit (lib.strings) concatStringsSep escapeShellArg;
> +  inherit (lib.options) mkEnableOption mkOption mkPackageOption;

```suggestion
  inherit (lib) mkIf types optionals optionalAttrs concatStringsSep escapeShellArg mkEnableOption mkOption mkPackageOption;
```

those are implementation specific we really shouldn't care to much about
