From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 20:24:40 +0000
Message-ID: <291245.rc1529227829@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.3851be87bcc4@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.3851be87bcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529227829
X-GitHub-Login: nim65s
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

using rec is an anti-pattern, ref: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/18 / https://github.com/NixOS/nixpkgs/pull/119942
