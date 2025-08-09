From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sat, 09 Aug 2025 09:19:00 +0000
Message-ID: <403580.rc2264625052@nixpkgs.nixlore.dev>
In-Reply-To: <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2264625052
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rl_custom_function/package.nix b/pkgs/by-name/rl/rl_custom_function/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-TFOlsWX9PJkOnsqU7JcLhzXX5tNgJUp5z8GKOT/kulU=";
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = " Inject custom functions into readline";

```suggestion
    description = "Inject custom functions into readline";
```
