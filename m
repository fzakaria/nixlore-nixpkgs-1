From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Tue, 10 Jun 2025 17:50:50 +0000
Message-ID: <384975.rc2138473796@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2138473796
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  inherit enableCUDA;
> +
> +  src = fetchurl {
> +    url = "https://files.inria.fr/starpu/starpu-${finalAttrs.version}/starpu-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-HrPfVRCJFT/m4LFyrZURhDS0qB6p6qWiw4cl0NtTsT4=";
> +  };
> +
> +  # Runtime build dependencies

```suggestion
```
