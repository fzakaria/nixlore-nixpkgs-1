From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 07 Feb 2025 10:06:49 +0000
Message-ID: <358638.rc1946282539@nixpkgs.nixlore.dev>
In-Reply-To: <358638.patch.53db1f0e1f0a@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev> <358638.patch.53db1f0e1f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#discussion_r1946282539
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -52,13 +52,12 @@ buildPythonPackage rec {
>      git commit -m "workaround setuptools-scm"
>  
>      substituteInPlace pyproject.toml \

for the next PRs (it has limitations too), but I think there is `pythonRelaxDeps` that could help with that
