From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Mon, 24 Feb 2025 06:57:26 +0000
Message-ID: <356174.rc1967110386@nixpkgs.nixlore.dev>
In-Reply-To: <356174.patch.720170e06206@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.patch.720170e06206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1967110386
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
> @@ -0,0 +1,53 @@
> [...]
> +    importlib-resources
> +    packaging
> +    referencing
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

```suggestion
    pytestCheckHook
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
```
