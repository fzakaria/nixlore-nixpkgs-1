From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.benchopt: init at 1.6.0
Date: Mon, 28 Apr 2025 07:31:33 +0000
Message-ID: <401838.rc2063053614@nixpkgs.nixlore.dev>
In-Reply-To: <401838.patch.5de616177140@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev> <401838.patch.5de616177140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838#discussion_r2063053614
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/benchopt/default.nix b/pkgs/development/python-modules/benchopt/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-/89xkqQ4bmfE+rvUzuQASa1S3h3Oqe82To0McAE5UX0=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    wheel

I think you can safely remove `wheel` here.
