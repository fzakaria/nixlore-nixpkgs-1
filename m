From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyipopt: init at 1.5.0
Date: Mon, 02 Dec 2024 10:58:23 +0000
Message-ID: <349036.rc1865646852@nixpkgs.nixlore.dev>
In-Reply-To: <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
References: <349036@nixpkgs.nixlore.dev> <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349036#discussion_r1865646852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "cyipopt";
> +  version = "1.5.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mechmotum";
> +    repo = "cyipopt";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
To prevent branch/tag mismatch.
