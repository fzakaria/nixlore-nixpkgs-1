From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Sun, 08 Jun 2025 23:10:10 +0000
Message-ID: <407500.rc2134851243@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.45e698bb7ee5@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.45e698bb7ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2134851243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torf/default.nix b/pkgs/development/python-modules/torf/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "torf";
> +  version = "4.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "rndusr";
> +    repo = "torf";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
