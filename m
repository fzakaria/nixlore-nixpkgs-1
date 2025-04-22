From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 07:55:10 +0000
Message-ID: <388735.rc2053552903@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050285806@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050285806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2053552903
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pytestCheckHook,
> +  pythonAtLeast,
> +
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +
> +  accelerate,

Thanks, I removed this since it can be deduced from the code below easily.
