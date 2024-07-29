From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Mon, 29 Jul 2024 00:24:14 +0000
Message-ID: <321304.rc1694383982@nixpkgs.nixlore.dev>
In-Reply-To: <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1694383982
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pytask-dev";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-b+sS+l0Rp5bb8Dh6UBv3xHYTYKFp3dD5AuLqxB3n6Go=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
