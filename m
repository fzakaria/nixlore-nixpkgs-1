From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] velocity: init at 3.4.0-unstable-2025-02-28
Date: Thu, 27 Feb 2025 17:45:58 +0000
Message-ID: <384071.rc1974071519@nixpkgs.nixlore.dev>
In-Reply-To: <384071.patch.30f82d2e883b@nixpkgs.nixlore.dev>
References: <384071@nixpkgs.nixlore.dev> <384071.patch.30f82d2e883b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384071#discussion_r1974071519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    homepage = "https://papermc.io/software/velocity";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      mit
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode # mitm-cache

```suggestion
      binaryBytecode # java deps
```
