From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 19:17:32 +0000
Message-ID: <365111.rc1885362184@nixpkgs.nixlore.dev>
In-Reply-To: <365111.rc1885007863@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.rc1885007863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885362184
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  pythonImportsCheck = [ "inflate64" ];
> +

Same error as multivolumefile when removing this.
