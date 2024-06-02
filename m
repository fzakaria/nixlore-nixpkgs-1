From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Sun, 02 Jun 2024 22:17:32 +0000
Message-ID: <305426.rc1623661856@nixpkgs.nixlore.dev>
In-Reply-To: <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1623661856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, hatchling
> +, sphinx
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-moderncmakedomain";
> +  version = "3.27.0";
> +  disabled = isPy27;

```suggestion
```
python2 is so EOL, we don't need to care
