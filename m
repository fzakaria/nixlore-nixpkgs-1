From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.rbtools: fix
Date: Sun, 08 Jun 2025 05:48:15 +0000
Message-ID: <414886.rc2134432349@nixpkgs.nixlore.dev>
In-Reply-To: <414886.patch.47362b472a7a@nixpkgs.nixlore.dev>
References: <414886@nixpkgs.nixlore.dev> <414886.patch.47362b472a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414886#discussion_r2134432349
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydiffx/default.nix b/pkgs/development/python-modules/pydiffx/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # AttributeError: 'GetUnifiedDiffHunksTests' object has no attribute 'assertRaisesRegexp'
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    kgb
> +  ];

Is this needed when doCheck is set to false?
