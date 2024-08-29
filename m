From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:57:10 +0000
Message-ID: <333225.rc1736723057@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.ec1d5dfecb57@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.ec1d5dfecb57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736723057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-json/default.nix b/pkgs/development/python-modules/sqlalchemy-json/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  inherit version;
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "edelooff";
> +    repo = "sqlalchemy-json";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
