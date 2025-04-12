From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Sat, 12 Apr 2025 09:13:26 +0000
Message-ID: <397636.rc2040615401@nixpkgs.nixlore.dev>
In-Reply-To: <397636.rc2040390083@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.rc2040390083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040615401
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "colcon_notification"
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--ignore=test/test_flake8.py"
> +    "--ignore=test/test_spell_check.py"

Yes, look at my suggestion, the path to the second test is missing `test/`.
```
> Disabled tests path glob "test_spell_check.py" does not match any paths. Aborting
```
This is pretty clear ;)

Sorry for the wrong patch though.
