From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 17 Apr 2025 13:03:58 +0000
Message-ID: <388735.rc2048896164@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006208366@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006208366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2048896164
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +  stdenv,
> +  setuptools,
> +  setuptools-scm,
> +  torch,
> +  triton,
> +  transformers ? null,

Simply get rid of all these default values, they are not needed. (Unless I missed something).
