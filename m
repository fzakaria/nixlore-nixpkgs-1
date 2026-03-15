From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 15 Mar 2026 06:23:47 +0000
Message-ID: <363992.rc2936326430@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2936326430
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      repo = "desktop";
> +      tag = version;
> +      hash = "sha256-a0Uxwjd8//IKZQhIxnF/pYBtq/FX9CBs5wU4k9tAS2g=";
> +      fetchSubmodules = true;
> +    };
> +
> +    postUnpack = ''
> +      mkdir -p source/engine

```suggestion
      mkdir source/engine
```

`-p` is not needed.  The `source` directory already exists and contains files.
