From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyditz: fix build
Date: Mon, 28 Oct 2024 07:46:00 +0000
Message-ID: <351822.rc1818513528@nixpkgs.nixlore.dev>
In-Reply-To: <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev> <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822#discussion_r1818513528
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
> @@ -12,21 +12,21 @@ python3Packages.buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = with python3Packages; [
>      pyyaml
>      six
>      jinja2
>      cerberus
>    ];
>  
> -  nativeCheckInputs = with python3Packages; [ unittestCheckHook ];

Could you please check if we can run the tests? Perhaps it's required to switch from PyPI to the upstream source.

-> https://hg.sr.ht/~zondo/pyditz/browse/tests?rev=tip
