From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarif-tools: init at 2.0.0
Date: Fri, 10 May 2024 20:45:59 +0000
Message-ID: <283208.rc1597216572@nixpkgs.nixlore.dev>
In-Reply-To: <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
References: <283208@nixpkgs.nixlore.dev> <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283208#discussion_r1597216572
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sarif-tools/default.nix b/pkgs/development/python-modules/sarif-tools/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "sarif-tools";
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = pname;

```suggestion
    repo = "sarif-tools";
```
