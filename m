From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-responses: init at 0.5.1
Date: Mon, 24 Jun 2024 03:23:30 +0000
Message-ID: <321862.rc1650289120@nixpkgs.nixlore.dev>
In-Reply-To: <321862.rc1650273306@nixpkgs.nixlore.dev>
References: <321862@nixpkgs.nixlore.dev> <321862.rc1650273306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321862#discussion_r1650289120
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

No is not an application.
