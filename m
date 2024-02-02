From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Fri, 02 Feb 2024 06:14:47 +0000
Message-ID: <285232.rc1475586482@nixpkgs.nixlore.dev>
In-Reply-To: <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1475586482
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "celeste64";
> +  version = "0-unstable-2024-01-31";
> +
> +  src = fetchFromGitHub {
> +    repo = "Celeste64";
> +    owner = "ExOK";
> +    sha256 = "sha256-S9KOtCrJSsIQxvZWjiHUYEiM9/TbO0q6vSDPwJfyW3I=";

```suggestion
    hash = "sha256-S9KOtCrJSsIQxvZWjiHUYEiM9/TbO0q6vSDPwJfyW3I=";
```
