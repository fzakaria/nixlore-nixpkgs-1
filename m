From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tkinter-gl: init at 1.0
Date: Wed, 04 Jun 2025 11:57:54 +0000
Message-ID: <413285.rc2126423975@nixpkgs.nixlore.dev>
In-Reply-To: <413285.rc2125451573@nixpkgs.nixlore.dev>
References: <413285@nixpkgs.nixlore.dev> <413285.rc2125451573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413285#discussion_r2126423975
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [ tkinter ];
> +
> +  pythonImportsCheck = [ "tkinter_gl" ];
> +

They are really examples, not pytest tests. They should work correctly now.
