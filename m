From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Tue, 28 Jan 2025 23:33:00 +0000
Message-ID: <375143.rc1933003924@nixpkgs.nixlore.dev>
In-Reply-To: <375143.patch.3c325aadc784@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.patch.3c325aadc784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1933003924
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parallel-ssh/default.nix b/pkgs/development/python-modules/parallel-ssh/default.nix
> @@ -0,0 +1,40 @@
> +{
> +  buildPythonPackage,
> +  lib,
> +  fetchFromGitHub,
> +  setuptools,
> +  gevent,
> +  ssh-python,
> +  ssh2-python,

Please, sort the inputs by order of apparition in the derivation.
Only exception, `lib` (and `stdenv`, does not apply here) should always go at the top.
