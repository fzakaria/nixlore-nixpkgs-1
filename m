From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syntax: init at 0.1.27
Date: Mon, 27 Nov 2023 23:22:49 +0000
Message-ID: <266473.rc1406888564@nixpkgs.nixlore.dev>
In-Reply-To: <266473.patch.2bf9847a020f@nixpkgs.nixlore.dev>
References: <266473@nixpkgs.nixlore.dev> <266473.patch.2bf9847a020f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266473#discussion_r1406888564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syntax/package.nix b/pkgs/by-name/sy/syntax/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "DmitrySoshnikov";
> +    repo = "syntax";
> +    rev = "v${version}";
> +    hash = "sha256-5ZbelnZQvJ9k4GbWR+lDEgxXGLt4VsXput9nBV8nUdc=";
> +  };
> +
> +  npmDepsHash = "sha256-jZwbRGGg4tek6Jr+V7/SceJlsbIv7jFWQ+qa+fnChTw=";
> +

```suggestion

  nativeBuildInputs = lib.optional stdenv.isDarwin python3;

```

see ofborg error
