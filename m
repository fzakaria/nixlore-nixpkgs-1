From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scalene: fix build on Linux and Darwin
Date: Thu, 11 Jul 2024 05:27:51 +0000
Message-ID: <326169.rc1673419302@nixpkgs.nixlore.dev>
In-Reply-To: <326169.patch.f08d1e080da1@nixpkgs.nixlore.dev>
References: <326169@nixpkgs.nixlore.dev> <326169.patch.f08d1e080da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326169#discussion_r1673419302
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -10,9 +11,11 @@
> [...]
>    numpy,
>    psutil,
> -  pynvml,
> +  pynvml, # to be removed on next release
> +  nvidia-ml-py,
>    pytestCheckHook,
>    pythonOlder,
> +  python3,

```suggestion
```

also I see this was formatted with `nixfmt-rfc-style` in 59b1aef59071cae6e87859dc65de973d2cc595c0 / #313628, so let's stick to that
