From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Tue, 21 May 2024 07:38:44 +0000
Message-ID: <299346.rc1607794819@nixpkgs.nixlore.dev>
In-Reply-To: <299346.r2067782523@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev> <299346.r2067782523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1607794819
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  disabledTestPaths = [
> +    "tests/test_api.py" # only 2 tests pass, and 24 fail. I am going to ignore entire file
> +    "tests/test_cli.py"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/cruft/cruft/blob/${version}/CHANGELOG.md";
> +    description = "Allows you to maintain all the necessary cruft for packaging and building projects separate from the code you intentionally write. Built on-top of, and fully compatible with, CookieCutter.";

Prefer short, single-sentence descriptions that do not end in periods. 

Descriptions should ideally make sense in a sentence like "(package name) is a/an (description).", without going on too long describing what it is. An example would be "SDL2 is a cross-platform multimedia library."

Extra descriptions should go into `longDescription` instead.
