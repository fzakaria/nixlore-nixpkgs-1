From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mbzero: init at 0.4
Date: Sun, 05 Jan 2025 03:27:57 +0000
Message-ID: <365120.rc1903189321@nixpkgs.nixlore.dev>
In-Reply-To: <365120.patch.59dc7d5d8e0d@nixpkgs.nixlore.dev>
References: <365120@nixpkgs.nixlore.dev> <365120.patch.59dc7d5d8e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365120#discussion_r1903189321
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbzero/default.nix b/pkgs/development/python-modules/mbzero/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dependencies = [
> +    requests
> +    requests-oauthlib
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

can you add `pythonCheckImports`?
