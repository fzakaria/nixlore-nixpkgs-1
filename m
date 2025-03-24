From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Mon, 24 Mar 2025 13:04:05 +0000
Message-ID: <392487.rc2010142194@nixpkgs.nixlore.dev>
In-Reply-To: <392487.rc2009259775@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.rc2009259775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2010142194
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeCheckInputs = [
> +    approvaltests
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_fixture"
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_normal"

Nevermind, I removed `disabledTests`, and added patches to fix the errors and warnings.
