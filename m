From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macholib: init at 1.16.3
Date: Sat, 28 Sep 2024 02:03:50 +0000
Message-ID: <344926.rc1779337479@nixpkgs.nixlore.dev>
In-Reply-To: <344926.rc1779273687@nixpkgs.nixlore.dev>
References: <344926@nixpkgs.nixlore.dev> <344926.rc1779273687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344926#discussion_r1779337479
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macholib/default.nix b/pkgs/development/python-modules/macholib/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    unittestCheckHook
> +  ];
> +
> +  build-system = [ setuptools ];
> +
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin"
> +  '';

Wait what? Why?
