From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Fri, 01 Mar 2024 06:13:23 +0000
Message-ID: <291663.rc1508523785@nixpkgs.nixlore.dev>
In-Reply-To: <291663.rc1507518730@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.rc1507518730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1508523785
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-leregcv3dv/D3WvFkYyjQePdKi4BgE0aj5PY6JiSKl8=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  makeFlags = [
> +    "CC=cc"
> +  ];

You mean if we remove `-Werror` it will compile on Darwin correctly?
