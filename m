From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Wed, 02 Apr 2025 06:27:28 +0000
Message-ID: <394954.rc2024149524@nixpkgs.nixlore.dev>
In-Reply-To: <394954.rc2023667472@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.rc2023667472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2024149524
X-GitHub-Login: drupol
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

Fixed.
