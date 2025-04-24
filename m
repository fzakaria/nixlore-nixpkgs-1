From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scenedetect: init at 0.6.6
Date: Thu, 24 Apr 2025 23:13:39 +0000
Message-ID: <401450.rc2059362398@nixpkgs.nixlore.dev>
In-Reply-To: <401450.patch.129f88a7d5d8@nixpkgs.nixlore.dev>
References: <401450@nixpkgs.nixlore.dev> <401450.patch.129f88a7d5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401450#discussion_r2059362398
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  preCheck = ''
> +    ln -s ${testsResources}/tests/resources tests/
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

```suggestion
    versionCheckHook
  ];
  versionCheckProgramArg = "version";
```
