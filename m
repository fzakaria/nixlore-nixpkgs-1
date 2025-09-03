From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Wed, 03 Sep 2025 07:04:19 +0000
Message-ID: <424646.rc2317972612@nixpkgs.nixlore.dev>
In-Reply-To: <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev> <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#discussion_r2317972612
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "leanclient";
> +  version = "0.1.13";
> +  pyproject = true;
> +
> +  src = fetchPypi {

```suggestion
  src = fetchFromGitHub {
```
use `fetchFromGitHub`
