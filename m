From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 02:01:39 +0000
Message-ID: <266099.rc1387395370@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387395370
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-2ImKDfm9hCORaH7iou/Lp979VSCugCM/Gqnb/CkTeOw=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ cmake setuptools ];

```suggestion
  nativeBuildInputs = [ cmake setuptools ];
```
