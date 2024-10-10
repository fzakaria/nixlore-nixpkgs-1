From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 17:04:46 +0000
Message-ID: <334482.rc1795815838@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795815838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +
> +      interval = mkOption {
> +        type = types.str;
> +        example = "15min";
> +
> +        default = "30min";
> +        description = ''
> +          How often to fetch nixpkgs if `cfg.nixpkgsClone.managedByModule` is true.

```suggestion
          How often to fetch nixpkgs if `services.pr-tracker.nixpkgsClone.managedByModule` is true.
```

we should also mention the format here. Probably systemd timer.
