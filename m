From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phase-cli: init at 1.18.6
Date: Sun, 05 Jan 2025 15:42:32 +0000
Message-ID: <370308.rc1903295577@nixpkgs.nixlore.dev>
In-Reply-To: <370308.rc1903233981@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev> <370308.rc1903233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308#discussion_r1903295577
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pyyaml
> +    toml
> +    python-hcl2
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];

```nix
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/source
collected 0 items

============================ no tests ran in 0.03s =============================
```
This is the error I am getting, the tests are in a folder called `tests`, I am not sure if there is a way to specify the test directory
