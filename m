From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 19:52:57 +0000
Message-ID: <386440.rc1976702526@nixpkgs.nixlore.dev>
In-Reply-To: <386440.patch.190100c498cb@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev> <386440.patch.190100c498cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976702526
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siphash24/default.nix b/pkgs/development/python-modules/siphash24/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  meson,
> +  meson-python,
> +  cython,
> +  pkg-config,
> +  c-siphash,
> +  c-stdaux,

```suggestion
```
