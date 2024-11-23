From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Sat, 23 Nov 2024 16:52:58 +0000
Message-ID: <334134.rc1855225956@nixpkgs.nixlore.dev>
In-Reply-To: <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1855225956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-61B7Yr8ig6cfVr7T4PxO7H04jvdrA2mc+ZQWZXKo2vM=";
> +  };
> +
> +  build-system = [ flit-core ];
> +
> +  dependencies = [ nltk ];
> +
> +  doCheck = true;

```suggestion
```
That's the default. Please specify `nativeCheckInputs`.
