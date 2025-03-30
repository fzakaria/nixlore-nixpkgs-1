From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 09:52:22 +0000
Message-ID: <394552.rc2020112517@nixpkgs.nixlore.dev>
In-Reply-To: <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020112517
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  setuptools,
> +
> +  # dependencies
> +  otb,
> +
> +  # tests
> +  pytestCheckHook,
> +  pytest-cov,

```suggestion
  pytest-cov-stub,
```
