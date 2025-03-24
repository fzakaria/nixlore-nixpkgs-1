From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 24 Mar 2025 15:00:04 +0000
Message-ID: <388735.rc2010358458@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006208366@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006208366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2010358458
X-GitHub-Login: hoh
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

Thanks! Changed with this commit (may be squashed): 2cd798d2bdf6a06830b17e61c59108cc6050cd48
