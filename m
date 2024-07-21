From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Sun, 21 Jul 2024 12:01:36 +0000
Message-ID: <326978.rc1685722601@nixpkgs.nixlore.dev>
In-Reply-To: <326978.rc1684107318@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.rc1684107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685722601
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpylist2/default.nix b/pkgs/development/python-modules/bpylist2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  patches = [ ./pylint-fix.patch ];
> +
> +  pythonImportsCheck = [ "bpylist2" ];
> +  nativeCheckInputs = [
> +    pytest-pylint
> +    pytest-pycodestyle

commonly such arguments are patched out of pyproject.toml or setup.cfg or wherever they are defined in postPatch
