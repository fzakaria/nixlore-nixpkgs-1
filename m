From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Sun, 03 Aug 2025 16:57:52 +0000
Message-ID: <398562.rc2250049764@nixpkgs.nixlore.dev>
In-Reply-To: <398562.patch.c8e0b7876860@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.patch.c8e0b7876860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2250049764
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    httpx
> +    h2
> +    deprecation
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportCheck = [ "storage3" ];

typo.

```suggestion
  pythonImportsCheck = [ "storage3" ];
```
