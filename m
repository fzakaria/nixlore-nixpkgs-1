From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add sphinx immaterial theme at version 12.2
Date: Sun, 29 Sep 2024 11:35:39 +0000
Message-ID: <332047.rc1780022210@nixpkgs.nixlore.dev>
In-Reply-To: <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
References: <332047@nixpkgs.nixlore.dev> <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332047#discussion_r1780022210
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    name = "sphinx-immaterial-npm-deps";
> +    src = "${src}";
> +    hash = "sha256-NUKCAsn3Y9/gDkez5NgnCMKoQm45JSvR/oAepChDAJg=";
> +  };
> +
> +  meta = {
> +    lib.description = "Adaptation of the popular mkdocs-material theme for the Sphinx documentation tool";
> +    lib.longDescription = ''

Not sure this `longDescription` is appropriate here, as it describes more details about how it does some things / where it comes from, instead of what it is. I think it's fine not having a long description.
