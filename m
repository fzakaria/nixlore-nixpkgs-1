From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 11:00:22 +0000
Message-ID: <345554.rc1795207425@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795207425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfatfs/default.nix b/pkgs/development/python-modules/pyfatfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +       --replace-fail 'setuptools ~= 67.8' setuptools \
> +       --replace-fail '"setuptools_scm[toml] ~= 7.1"' ""
> +  '';
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  passthru.tests = {
> +    pytest = callPackage ./tests.nix { };

Same here as above
