From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 18:18:03 +0000
Message-ID: <286496.rc1704479373@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1704210277@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1704210277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1704479373
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-workflow/default.nix b/pkgs/development/python-modules/pytest-workflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pytest_workflow" ];
> +
> +  meta = with lib; {
> +    description = "Configure workflow/pipeline tests using yaml files";
> +    homepage = "https://github.com/LUMC/pytest-workflow";
> +    license = licenses.agpl3Only;

Great catch! That was just what `nix-init` pulled in.
