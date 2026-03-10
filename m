From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 10 Mar 2026 20:11:11 +0000
Message-ID: <406748.rc2914180265@nixpkgs.nixlore.dev>
In-Reply-To: <406748.rc2908218130@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.rc2908218130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2914180265
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-YYdwZ0Hypd2fihpsQ6gPht6vHqcpeYP41TahC9jgxzQ=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ jinja2 ];
> +
> +  # Tests require a git repo

😕 Ok, that's fair...I guess I can always come back if _other_ folks end up finding it useful?
