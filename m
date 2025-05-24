From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-get-all: init at 1.4.1
Date: Sat, 24 May 2025 22:21:44 +0000
Message-ID: <409704.rc2105982359@nixpkgs.nixlore.dev>
In-Reply-To: <409704.patch.1b37ac5f3a45@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev> <409704.patch.1b37ac5f3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704#discussion_r2105982359
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-get-all/package.nix b/pkgs/by-name/ku/kubectl-get-all/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Like kubectl get all, but get really all resources";
> +    mainProgram = "kubectl-get_all";
> +    homepage = "https://github.com/stackitcloud/kubectl-get-all";
> +    changelog = "https://github.com/stackitcloud/kubectl-get-all/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/stackitcloud/kubectl-get-all/releases/tag/v${finalAttrs.version}";
```
