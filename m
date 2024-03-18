From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 21:35:17 +0000
Message-ID: <291245.rc1529314469@nixpkgs.nixlore.dev>
In-Reply-To: <291245.rc1529227829@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.rc1529227829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529314469
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozenlist2/default.nix b/pkgs/development/python-modules/frozenlist2/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {

Yeah I know but https://github.com/NixOS/nixpkgs/pull/271387 is not merged yet
