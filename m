From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit-po-hooks: init at 1.7.3
Date: Wed, 06 Nov 2024 11:24:21 +0000
Message-ID: <295568.rc1830855329@nixpkgs.nixlore.dev>
In-Reply-To: <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
References: <295568@nixpkgs.nixlore.dev> <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295568#discussion_r1830855329
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-po-hooks/default.nix b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pre-commit-po-hooks";
> +  version = "1.7.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mondeja";
> +    repo = pname;

```suggestion
    repo = "pre-commit-po-hooks";
```
#277994
