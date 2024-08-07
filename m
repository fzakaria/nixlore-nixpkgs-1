From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.apt-repo: init at 0-unstable-2023-09-27
Date: Wed, 07 Aug 2024 12:43:49 +0000
Message-ID: <332292.rc1706935174@nixpkgs.nixlore.dev>
In-Reply-To: <332292.patch.1c85e5b79180@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev> <332292.patch.1c85e5b79180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292#discussion_r1706935174
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pytestCheckHook,
> +  pythonOlder,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "apt-repo";
> +  version = "0-unstable-2023-09-27";

```suggestion
  version = "0.5-unstable-2023-09-27";
```
Looking at setup.py and PyPI, it was released as version 0.5.
https://github.com/brennerm/python-apt-repo/blob/0287c59317f9ec8e8edbf7c228665a7010f758e7/setup.py#L10
https://pypi.org/project/apt-repo/
