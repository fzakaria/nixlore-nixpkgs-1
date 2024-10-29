From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgkit: init at 1.2.3
Date: Tue, 29 Oct 2024 22:18:51 +0000
Message-ID: <300145.rc1821598208@nixpkgs.nixlore.dev>
In-Reply-To: <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
References: <300145@nixpkgs.nixlore.dev> <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300145#discussion_r1821598208
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgkit/default.nix b/pkgs/development/python-modules/imgkit/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ya3pPQKBJ3yJi5g8lZ8R8MwctKX+0URWDfpNJz+1DNg=";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +  nativeBuildInputs = [ python3Packages.setuptools-scm ];

```suggestion
  build-system = [ python3Packages.setuptools-scm ];
```
