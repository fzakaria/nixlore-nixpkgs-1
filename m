From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Mon, 13 May 2024 08:27:48 +0000
Message-ID: <310655.rc1598075152@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1598075152
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, starlette-wtf
> +, uvicorn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "beanhub-cli";
> +  version = "1.1.3";
> +  format = "pyproject";

```suggestion
  pyproject = true'
```
