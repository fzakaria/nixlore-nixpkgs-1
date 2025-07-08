From: "ifurther" <ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glueviz: init at 1.4.0
Date: Tue, 08 Jul 2025 17:50:10 +0000
Message-ID: <412734.rc2193114387@nixpkgs.nixlore.dev>
In-Reply-To: <412734.rc2187838881@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev> <412734.rc2187838881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734#discussion_r2193114387
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glue-qt/default.nix b/pkgs/development/python-modules/glue-qt/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ipykernel,
> +  matplotlib,
> +  numpy,
> +  pyqt-builder,
> +  pytestCheckHook,
> +  pytest-cov,
> +  pvextractor,
> +  libsForQt5,

I removed it.
