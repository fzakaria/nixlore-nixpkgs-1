From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glueviz: init at 1.4.0
Date: Sat, 05 Jul 2025 23:29:01 +0000
Message-ID: <412734.rc2187838618@nixpkgs.nixlore.dev>
In-Reply-To: <412734.patch.2bca66d00f97@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev> <412734.patch.2bca66d00f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734#discussion_r2187838618
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glue-core/default.nix b/pkgs/development/python-modules/glue-core/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  h5py,
> +  ipython,
> +  matplotlib,
> +  mpl-scatter-density,
> +  numpy,
> +  openpyxl,
> +  pandas,
> +  pyqt-builder,

It looks like this isn't required in `glue-core` anymore
