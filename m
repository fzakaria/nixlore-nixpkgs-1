From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Mon, 04 Nov 2024 12:25:23 +0000
Message-ID: <340184.rc1827651076@nixpkgs.nixlore.dev>
In-Reply-To: <340184.rc1826947618@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.rc1826947618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1827651076
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  buildInputs = [ mitschemeX11 ];
> +
> +  configurePhase = ''
> +    ln -r -s kernel/ghelper-pro.scm kernel/ghelper.scm
> +    ln -r -s solve/nnsolve.scm solve/solve.scm
> +    substituteInPlace load.scm \
> +      --replace-fail '/usr/local/scmutils/' "$out/lib/mit-scheme/"

I've updated the commit.
