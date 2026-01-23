From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 23 Jan 2026 16:34:32 +0000
Message-ID: <303209.rc2721973725@nixpkgs.nixlore.dev>
In-Reply-To: <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2721973725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +    ];
> +  };
> +
> +  checkTarget = "test";
> +  doCheck = true;
> +
> +  # Darwin: allow loopback sockets for tus tests
> +  __darwinAllowLocalNetworking = stdenv.hostPlatform.isDarwin;

```suggestion
  __darwinAllowLocalNetworking = true;
```
that one is fully ignored on linux
