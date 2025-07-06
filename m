From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.tessie-api: init at 0.1.2
Date: Sun, 06 Jul 2025 20:48:45 +0000
Message-ID: <422987.rc2188595276@nixpkgs.nixlore.dev>
In-Reply-To: <422987.patch.3da49d9d85c0@nixpkgs.nixlore.dev>
References: <422987@nixpkgs.nixlore.dev> <422987.patch.3da49d9d85c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422987#discussion_r2188595276
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tessie-api/default.nix b/pkgs/development/python-modules/tessie-api/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "andrewgierens";
> +    repo = "tessie_python_api";
> +    tag = "ref/tags/${version}";

```suggestion
    tag = version;
```
