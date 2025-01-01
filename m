From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.virtual-glob: init at 0.2.0
Date: Wed, 01 Jan 2025 07:41:40 +0000
Message-ID: <367475.rc1900342118@nixpkgs.nixlore.dev>
In-Reply-To: <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
References: <367475@nixpkgs.nixlore.dev> <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367475#discussion_r1900342118
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtual-glob/default.nix b/pkgs/development/python-modules/virtual-glob/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "virtual-glob";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "chrisjsewell";
> +    repo = "virtual-glob";
> +    rev = "v0.2.0";

```suggestion
    tag = "v${version}";
```
