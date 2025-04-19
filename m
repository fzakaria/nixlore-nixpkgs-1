From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 21:46:15 +0000
Message-ID: <400088.rc2051586473@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051586473
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "darksidelemm";
> +    repo = "cusf_predictor_wrapper";
> +    rev = "f4352834a037e3e2bf01a3fd7d5a25aa482e27c6";
> +    hash = "sha256-C8/5x8tim6s0hWgCC7LpN1hesdVME5kpQFqDTEyXHtg=";
> +  };
> +
> +  sourceRoot = "${src.name}/src";

```suggestion
  sourceRoot = "cusf_predictor_wrapper/src";
```
