From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Wed, 24 Jan 2024 22:32:44 +0000
Message-ID: <283290.rc1465623495@nixpkgs.nixlore.dev>
In-Reply-To: <283290.patch.06872dc0879d@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev> <283290.patch.06872dc0879d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#discussion_r1465623495
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "fuzzdb";
> +  version = "475.5656ab2";
> +
> +  src = fetchFromGitHub {
> +    owner = "fuzzdb-project";
> +    repo = "fuzzdb";
> +    rev = "5656ab25dc6bb43bae32236fab775658a90d7380";
> +    sha256 = "sha256-7AORrXi443+VK5lbgcjqW4QS7asbXu/dCKj8uCMC0PY=";

```suggestion
    hash = "sha256-7AORrXi443+VK5lbgcjqW4QS7asbXu/dCKj8uCMC0PY=";
```
