From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Wed, 22 May 2024 10:49:01 +0000
Message-ID: <299346.rc1609736416@nixpkgs.nixlore.dev>
In-Reply-To: <299346.rc1607794819@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev> <299346.rc1607794819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1609736416
X-GitHub-Login: PerchunPak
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

Changed to description from project's README (lowercase first letter was also used there, so I think this is what upstream prefers)

https://github.com/cruft/cruft?tab=readme-ov-file#trending-contributors
