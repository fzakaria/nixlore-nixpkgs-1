From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:57:45 +0000
Message-ID: <355563.rc1848728470@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.d984ae003276@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.d984ae003276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848728470
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xxtea/default.nix b/pkgs/development/python-modules/xxtea/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pytestCheckHook,
> +  nix-update-script,
> +}:
> +buildPythonPackage rec {
> +  pname = "xxtea";
> +  version = "3.3.0";
> +  pyproject = true;
> +

```suggestion

  disabled = pythonOlder "3.6";

```
nit
