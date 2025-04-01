From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 20:57:19 +0000
Message-ID: <394954.rc2023667472@nixpkgs.nixlore.dev>
In-Reply-To: <394954.patch.0d3a1cd88848@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.patch.0d3a1cd88848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2023667472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pytest_shared_session_scope" ];
> +
> +  meta = {
> +    description = "Pytest session-scoped fixture that works with xdist";

```suggestion
    description = "Pytest session-scoped fixture that works with xdist";
    changelog = "https://github.com/StefanBRas/pytest-shared-session-scope/blob/v${version}/CHANGELOG.md";
```
