From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-search: init at 0.3.1
Date: Mon, 26 Feb 2024 08:17:21 +0000
Message-ID: <291391.rc1502195219@nixpkgs.nixlore.dev>
In-Reply-To: <291391.rc1501864509@nixpkgs.nixlore.dev>
References: <291391@nixpkgs.nixlore.dev> <291391.rc1501864509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291391#discussion_r1502195219
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-search/package.nix b/pkgs/by-name/js/json-search/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "cosmo-ray";
> +    repo = "json-search";
> +    rev = version;
> +    hash = "sha256-bzo1qHYY9mVUFG0s8D68Y/t4UoBDBcKEF1+tCR2zTvY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    json_c

Indeed and I forgot glibc too. Good catch!
