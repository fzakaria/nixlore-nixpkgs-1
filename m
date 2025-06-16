From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyside6-fluent-widgets: init at 1.8.1
Date: Mon, 16 Jun 2025 17:38:46 +0000
Message-ID: <415446.rc2150521035@nixpkgs.nixlore.dev>
In-Reply-To: <415446.patch.58ba18419829@nixpkgs.nixlore.dev>
References: <415446@nixpkgs.nixlore.dev> <415446.patch.58ba18419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415446#discussion_r2150521035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  pyside6,
> +}:
> +
> +buildPythonPackage {
> +  pname = "pysidesix-frameless-window";
> +  version = "0.7.3-unstable-2025-05-20";

same.
