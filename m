From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:56:20 +0000
Message-ID: <381233.rc1951590166@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951542004@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951590166
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
> @@ -94,6 +96,10 @@ buildPythonPackage rec {
>        "tests/unit/packages/test_apt_cache.py"
>        "tests/unit/packages/test_deb.py"
>        "tests/unit/packages/test_chisel.py"
> +      # Relies upon presence of java binaries
> +      "tests/unit/plugins/test_ant_plugin.py"
> +      "tests/unit/plugins/test_java_plugin.py"
> +      "tests/unit/plugins/test_maven_plugin.py"

I understand, but I don't think it adds complexity. In any case, you decide.
