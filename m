From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:06:21 +0000
Message-ID: <402019.rc2197684767@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.a4796c3d1278@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.a4796c3d1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197684767
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "phodina";
> +    repo = "depthai-data";
> +    rev = "3b7dc1d3ddde1961c5d47b5188993fc9b3860349";
> +    hash = "sha256-wdgPziAilht/e3LEjSnYPwfbNgrG22fXdA0cQ6wl4zE=";
> +  };
> +
> +  # No build phase needed, this is just data
> +  dontBuild = true;

```suggestion
  dontConfigure = true;
  dontBuild = true;
```
