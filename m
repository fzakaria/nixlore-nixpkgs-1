From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 11:47:43 +0000
Message-ID: <353033.rc1826554265@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.db8c8b5413f3@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.db8c8b5413f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826554265
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  setuptools-git,
> +  numpy,
> +  pillow,
> +}:
> +buildPythonPackage rec {
> +  pname = "daltonlens";
> +  version = "0.1.5";
> +  disabled = pythonOlder "3.7";

```suggestion
```
