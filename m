From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Sat, 12 Oct 2024 07:42:17 +0000
Message-ID: <299346.rc1797626783@nixpkgs.nixlore.dev>
In-Reply-To: <299346.rc1607794819@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev> <299346.rc1607794819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1797626783
X-GitHub-Login: gador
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

Doesn't matter what upstream preffers in an `nixpkgs` description. Please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
(Use capitalized beginning, do not start with the package name)
