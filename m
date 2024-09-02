From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Mon, 02 Sep 2024 07:09:02 +0000
Message-ID: <327446.rc1740425108@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1740157893@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1740157893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1740425108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "guidata";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-zxP92BrUNmX4GjsNRuRO7UH29/HPHShSKniTYIqP148=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];

Never mind. I think the nixfmt rules changed.
