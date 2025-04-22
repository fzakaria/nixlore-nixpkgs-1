From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 15:04:58 +0000
Message-ID: <388735.rc2054319248@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050287083@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2054319248
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +
> +  accelerate,
> +  build,
> +  datasets,
> +  deepspeed ? null,

Np :)
Please, remove the `? null` though.
