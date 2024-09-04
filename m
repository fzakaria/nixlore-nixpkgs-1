From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Wed, 04 Sep 2024 21:52:54 +0000
Message-ID: <327446.rc1744545692@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1740156091@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1740156091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1744545692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13513,6 +13517,8 @@ self: super: with self; {
>  
>    qmk-dotty-dict = callPackage ../development/python-modules/qmk-dotty-dict { };
>  
> +  qwt = callPackage ../development/python-modules/qwt { };

> [pypi.org/project/PythonQwt](https://pypi.org/project/PythonQwt/) exists but [pypi.org/project/qwt](https://pypi.org/project/qwt/) doesn't

OK. IIRC in the past we said that `py` and `python-` alike prefixes should be removed from the pname, but the current `python.section.md` docs don't say that anymore.
