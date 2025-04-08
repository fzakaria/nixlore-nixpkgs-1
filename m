From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 07:35:05 +0000
Message-ID: <396754.rc2032582092@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2032570208@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2032570208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032582092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Skip the linter and spell check tests that require additional dependencies
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +    "test/test_spell_check.py"
> +  ];
> +  pythonImportsCheck = [ "colcon_core" ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";

> Nope

Could you please detail? What does "nope" means? Does it produce an error?
