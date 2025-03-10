From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: init at 0.1.29
Date: Mon, 10 Mar 2025 12:47:21 +0000
Message-ID: <388501.rc1987218321@nixpkgs.nixlore.dev>
In-Reply-To: <388501.patch.1962b52ad23d@nixpkgs.nixlore.dev>
References: <388501@nixpkgs.nixlore.dev> <388501.patch.1962b52ad23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388501#discussion_r1987218321
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  doInstallCheck = false;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "RLAMA - Retrieval-Augmented Language Model Adapter";

```suggestion
    description = "Retrieval-Augmented Language Model Adapter";
```
