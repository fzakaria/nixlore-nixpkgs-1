From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Wed, 14 Aug 2024 08:22:38 +0000
Message-ID: <331359.rc1716506159@nixpkgs.nixlore.dev>
In-Reply-To: <331359@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1716506159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix

This package is missing `nativeCheckInputs`. But you could also drop the package if you prefer because you're not using it anymore.
