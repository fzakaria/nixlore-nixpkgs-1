From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefect: init at 3.2.7
Date: Wed, 26 Feb 2025 03:09:50 +0000
Message-ID: <384484.rc1970835119@nixpkgs.nixlore.dev>
In-Reply-To: <384484.patch.68d38bed114a@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev> <384484.patch.68d38bed114a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484#discussion_r1970835119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coolname/default.nix b/pkgs/development/python-modules/coolname/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "coolname";
> +    rev = version;
> +    hash = "sha256-6po9SJGVvOEoSSBtRsbbFE59APFrSkF7uQqaJA8ejoU=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

Wheel can be removed
