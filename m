From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Mon, 24 Mar 2025 00:01:51 +0000
Message-ID: <377524.rc2009305651@nixpkgs.nixlore.dev>
In-Reply-To: <377524.rc1997731708@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.rc1997731708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r2009305651
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pipInstallFlags = [
> +    "--no-use-pep517"
> +    "--no-deps"
> +  ];
> +
> +  postInstall = ''
> +    cmake ./
> +    make

Moved to postBuild
