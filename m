From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:55:49 +0000
Message-ID: <333225.rc1736719859@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.59b9f8f6a5d4@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.59b9f8f6a5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736719859
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-smtpd/default.nix b/pkgs/development/python-modules/pytest-smtpd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Vu2D2hfxBYxgXQ4Gjr+jFpac9fjpLL2FftBhnqrcQaA=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    pytest

We usually put that in `buildInputs` just in case a package uses a different version of pytest.
