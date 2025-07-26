From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Sat, 26 Jul 2025 19:31:00 +0000
Message-ID: <425503.rc2233213231@nixpkgs.nixlore.dev>
In-Reply-To: <425503.patch.3dbd22798422@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev> <425503.patch.3dbd22798422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#discussion_r2233213231
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  pname = "robotframework-browser";
> +  version = "19.6.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "MarketSquare";
> +    repo = "robotframework-browser";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
