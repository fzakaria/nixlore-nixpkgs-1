From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Sun, 25 May 2025 18:20:50 +0000
Message-ID: <410377.rc2106272200@nixpkgs.nixlore.dev>
In-Reply-To: <410377.rc2106187714@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.rc2106187714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106272200
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "pymp4";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-vJ53cyqKFD00w4qoYqVBgHFiRpOOS/PgdYXRklK3e7U=";
> +  };

I found [this issue](https://github.com/beardypig/pymp4/issues/23) which describes tests failing in the exact manner they failed for me on my end. The issue mentions a change made in Python that v2.8.8 of construct is not compatible with.
