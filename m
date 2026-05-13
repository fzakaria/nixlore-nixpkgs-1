From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:33:11 +0000
Message-ID: <409878.rc3237271982@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.ac1ab1e95cef@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.ac1ab1e95cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237271982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-api-key/default.nix b/pkgs/development/python-modules/djangorestframework-api-key/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-TyYSO3OQslipl2T5BtsTABaTJD4HMCX61TOZXNR+lXE=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    wheel

wheel is almost never required, it was just cargo culted based on some old setuptools examples.
