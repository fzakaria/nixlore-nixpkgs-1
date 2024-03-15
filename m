From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.tpm2-pytss:_2.1.0_=E2=86=92_2?= =?utf-8?q?.2.1?=
Date: Fri, 15 Mar 2024 12:21:43 +0000
Message-ID: <288186.rc1526211279@nixpkgs.nixlore.dev>
In-Reply-To: <288186.patch.ad4a973a56c8@nixpkgs.nixlore.dev>
References: <288186@nixpkgs.nixlore.dev> <288186.patch.ad4a973a56c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288186#discussion_r1526211279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -20,50 +19,17 @@
> [...]
>    pname = "tpm2-pytss";
> -  version = "2.1.0";
> +  version = "2.2.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {

FYI we can also just fetch from GitHub. There is often really no point fetching something from pypi
