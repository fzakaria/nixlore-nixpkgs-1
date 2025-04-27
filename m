From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedl1: init at 1.0.1
Date: Sun, 27 Apr 2025 09:07:58 +0000
Message-ID: <402148.rc2062570837@nixpkgs.nixlore.dev>
In-Reply-To: <402148.patch.d6528d90d236@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev> <402148.patch.d6528d90d236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148#discussion_r2062570837
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedl1/default.nix b/pkgs/development/python-modules/sortedl1/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    scikit-learn
> +    scipy
> +  ];
> +
> +  pythonImportsCheck = [
> +    "sortedl1"
> +  ];
> +

```suggestion

  nativeBuildInputs = [
    pytestCheckHook
  ];
```
