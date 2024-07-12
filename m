From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dohq-artifactory: init at 0.10.0
Date: Fri, 12 Jul 2024 00:19:35 +0000
Message-ID: <323846.rc1674861577@nixpkgs.nixlore.dev>
In-Reply-To: <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
References: <323846@nixpkgs.nixlore.dev> <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323846#discussion_r1674861577
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pyjwt
> +  ];
> +
> +  pythonImportsCheck = [ "artifactory" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ responses ];

```suggestion
  nativeCheckInputs = [ 
    pytestCheckHook
    responses
  ];
```
Besides this, LGTM.
