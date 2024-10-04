From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.boto{core,3}: 1.34.131 -> 1.35.30, awscli: 1.33.13 -> 1.34.30
Date: Fri, 04 Oct 2024 22:15:48 +0000
Message-ID: <345657.rc1788381522@nixpkgs.nixlore.dev>
In-Reply-To: <345657.rc1788374241@nixpkgs.nixlore.dev>
References: <345657@nixpkgs.nixlore.dev> <345657.rc1788374241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345657#discussion_r1788381522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
> @@ -3,34 +3,37 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-TtKKsDZ1uwCKKQxFLF3deqpdTj+hkSqtvfkwV+6ENis=";
> +    hash = "sha256-q1NQ6KUOSNNx+i1RfWXCmkDEN4jLmhU4f5PqxaI98P0=";
>    };
>  
> -  pythonRelaxDeps = [ "urllib3" ];
> +  # pythonRelaxDeps = [ "urllib3" ];

It works without it. I forgot to remove it.
Now it's done.
