From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sat, 07 Jun 2025 12:21:17 +0000
Message-ID: <409698.rc2133792718@nixpkgs.nixlore.dev>
In-Reply-To: <409698.patch.dbc6b58ac452@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.patch.dbc6b58ac452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2133792718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-reraise/default.nix b/pkgs/development/python-modules/pytest-reraise/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  pythonImportsCheck = [ "pytest_reraise" ];
> +
> +  meta = {
> +    description = "Make multi-threaded pytest test cases fail when they should";
> +    longDescription = ''
> +      Make multi-threaded pytest test cases fail when they should
> +    '';

```suggestion
```
