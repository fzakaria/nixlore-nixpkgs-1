From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sratoolkit: 2.11.3 -> 3.1.1, build from source
Date: Mon, 29 Jul 2024 16:30:04 +0000
Message-ID: <326174.rc1695525842@nixpkgs.nixlore.dev>
In-Reply-To: <326174.patch.35db6ff3e7cf@nixpkgs.nixlore.dev>
References: <326174@nixpkgs.nixlore.dev> <326174.patch.35db6ff3e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326174#discussion_r1695525842
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/sratoolkit/package.nix b/pkgs/by-name/sr/sratoolkit/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  # NOTE: When updating make sure to update ncbi-vdb as well for versions to match
> +  version = "3.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ncbi";
> +    repo = "sra-tools";
> +    rev = finalAttrs.version;

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
