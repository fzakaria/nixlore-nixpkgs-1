From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 07 Feb 2025 10:50:43 +0000
Message-ID: <358638.rc1946340875@nixpkgs.nixlore.dev>
In-Reply-To: <358638.rc1946282539@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev> <358638.rc1946282539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#discussion_r1946340875
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -52,13 +52,12 @@ buildPythonPackage rec {
>      git commit -m "workaround setuptools-scm"
>  
>      substituteInPlace pyproject.toml \

pythonRelaxDeps already used below, this is replacement of the build dependenices https://github.com/microsoft/playwright-python/blob/ca0cf3efdaaa5f9eb3b49a0331eb84b1908620ac/pyproject.toml#L2
