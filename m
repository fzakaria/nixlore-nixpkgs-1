From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Mon, 26 May 2025 03:42:53 +0000
Message-ID: <410377.rc2106458861@nixpkgs.nixlore.dev>
In-Reply-To: <410377.rc2106187714@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.rc2106187714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106458861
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

Well that's a shame. I honestly just wanted this for myself though, so it's not really important to be merged. I'll go ahead and close the PR. Thanks for your help!
