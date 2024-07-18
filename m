From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 18 Jul 2024 22:03:56 +0000
Message-ID: <328258.rc1683554652@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.f2416db518c8@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.f2416db518c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1683554652
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lm-format-enforcer/default.nix b/pkgs/development/python-modules/lm-format-enforcer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "lm-format-enforcer";
> +  version = "0.10.4";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "noamgat";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
