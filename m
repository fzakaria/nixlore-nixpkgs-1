From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Wed, 18 Jun 2025 20:18:29 +0000
Message-ID: <417475.rc2155424801@nixpkgs.nixlore.dev>
In-Reply-To: <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2155424801
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -5,19 +5,22 @@
> [...]
> -    owner = "valr";
> -    repo = "awf";
> -    rev = "v${version}";
> -    sha256 = "0jl2kxwpvf2n8974zzyp69mqhsbjnjcqm39y0jvijvjb1iy8iman";
> +    owner = "luigifab";
> +    repo = "awf-extended";
> +    tag = "v${version}";
> +    sha256 = "60e71e05a6620b54debc0a148ddbf911fc314b1e0cf6c9cf159a104bfca57bb6";

```suggestion
    hash = "sha256-HZEsg3eEysPSkj3hj6KwcZTUI5FOzbOEYbu6RDdx9q4=";
```
