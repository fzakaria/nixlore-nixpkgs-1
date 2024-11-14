From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Thu, 14 Nov 2024 15:47:33 +0000
Message-ID: <355835.rc1842454815@nixpkgs.nixlore.dev>
In-Reply-To: <355835.patch.a488b52c8ff0@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.patch.a488b52c8ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1842454815
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-fsm/default.nix b/pkgs/development/python-modules/django-fsm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ django ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} manage.py test

Shouldn't `python3` already be in PATH? Plus, python means Python 2 (!)
