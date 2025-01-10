From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: cleanup
Date: Fri, 10 Jan 2025 08:38:41 +0000
Message-ID: <372512.rc1910002154@nixpkgs.nixlore.dev>
In-Reply-To: <372512.rc1909945953@nixpkgs.nixlore.dev>
References: <372512@nixpkgs.nixlore.dev> <372512.rc1909945953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372512#discussion_r1910002154
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -72,7 +79,9 @@ python3Packages.buildPythonApplication rec {
>      ''
>        export HOME=$(mktemp -d)
>        export FONTCONFIG_FILE=${fontsConf};
> -      # For tests/test_misc.py::test_autostart
> +    ''
> +    # For tests/test_misc.py::test_autostart

Hard to read or not, subjective or not, I believe that those comments shouldn't end up in the final derivation. But OK, since there is no established rule in the project about this, I would not consider this as a blocker and move on.
