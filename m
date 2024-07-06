From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lorri: 1.6.0 -> 1.7.0
Date: Sat, 06 Jul 2024 18:18:49 +0000
Message-ID: <322749.rc1667402913@nixpkgs.nixlore.dev>
In-Reply-To: <322749.patch.f00c486f9aa1@nixpkgs.nixlore.dev>
References: <322749@nixpkgs.nixlore.dev> <322749.patch.f00c486f9aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322749#discussion_r1667402913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -14,10 +14,10 @@ let
> [...]
>    # It will copy some required files if necessary.
>    # Also don’t forget to run `nix-build -A lorri.tests`
> -  version = "1.6.0";
> -  gitRev = "1.6.0";
> -  sha256 = "sha256-peelMKv9GOTPdyb1iifzlFikeayTchqaYCgeXyR5EgM=";
> -  cargoSha256 = "sha256-UFAmTYnCqsQxBnCm1zMu+BcWIZMuuxvpF7poLlzC6Kg=";
> +  version = "1.7.0";
> +  gitRev = version;

```suggestion
```
we might as well delete this now
