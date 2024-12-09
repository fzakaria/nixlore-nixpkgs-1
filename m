From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:28:26 +0000
Message-ID: <360310.rc1875899416@nixpkgs.nixlore.dev>
In-Reply-To: <360310.rc1868430524@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.rc1868430524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875899416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  optional-dependencies = {
> +    ghidra = [ pyside6 ];
> +    test = [
> +      flake8
> +      pytest
> +      pytest-qt
> +    ];

or even want them. Failing builds because of linters is useless busy work for us.
