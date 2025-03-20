From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 20 Mar 2025 18:18:10 +0000
Message-ID: <388735.rc2006208366@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006208366
X-GitHub-Login: Sigmanificient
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

Not sure, but wouldn't it be better to use `withX ? false` rather than `X ? null` ?
