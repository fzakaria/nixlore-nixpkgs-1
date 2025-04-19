From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sat, 19 Apr 2025 14:20:47 +0000
Message-ID: <394476.rc2051492406@nixpkgs.nixlore.dev>
In-Reply-To: <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2051492406
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +let
> +  version = "0.3.3";
> +
> +  icon = fetchurl {
> +    url = "https://gitlab.com/BoltsJ/cuteNTR/-/raw/${version}/setup/gui/com.gitlab.BoltsJ.cuteNTR.svg";
> +    hash = "sha256-bnSNJh13E2U11b+qW0SjfvZQ/VQi5Dbuz65g3svTgWo=";
> +  };

```suggestion
```
