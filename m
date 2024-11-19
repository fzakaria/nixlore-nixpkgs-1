From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 19 Nov 2024 16:05:48 +0000
Message-ID: <357313.rc1848643160@nixpkgs.nixlore.dev>
In-Reply-To: <357313.patch.8f96962c9d2b@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.patch.8f96962c9d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1848643160
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Structured text generation (core)";
> +    homepage = "https://github.com/outlines-dev/outlines-core";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ danieldk ];
> +  };

```suggestion
  meta = {
    description = "Structured text generation (core)";
    homepage = "https://github.com/outlines-dev/outlines-core";
    changelog = "https://github.com/dottxt-ai/outlines-core/releases/tag/${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ danieldk ];
  };
```
