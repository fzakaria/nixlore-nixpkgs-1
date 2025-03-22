From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bump-my-version: init at 1.0.2
Date: Sat, 22 Mar 2025 22:01:59 +0000
Message-ID: <392040.rc2008955291@nixpkgs.nixlore.dev>
In-Reply-To: <392040.patch.f7878586fecc@nixpkgs.nixlore.dev>
References: <392040@nixpkgs.nixlore.dev> <392040.patch.f7878586fecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392040#discussion_r2008955291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    pytest-mock
> +    pytestCheckHook
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = "--version";
> +
> +  __darwinAllowNetworking = true;

```suggestion
  __darwinAllowLocalNetworking = true;
```
oops I gave you a wrong indication.
