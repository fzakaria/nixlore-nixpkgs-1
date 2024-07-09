From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Tue, 09 Jul 2024 10:46:34 +0000
Message-ID: <325625.rc1670268554@nixpkgs.nixlore.dev>
In-Reply-To: <325625.r2165909856@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev> <325625.r2165909856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1670268554
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, bandit, coverage, flake8, nose

Please apply the newer `nixfmt` formatter to this file
