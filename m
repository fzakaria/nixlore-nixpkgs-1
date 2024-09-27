From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python 3.12.4 regression fixes
Date: Fri, 27 Sep 2024 09:04:30 +0000
Message-ID: <320020.rc1778288916@nixpkgs.nixlore.dev>
In-Reply-To: <320020.rc1772033439@nixpkgs.nixlore.dev>
References: <320020@nixpkgs.nixlore.dev> <320020.rc1772033439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320020#discussion_r1778288916
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -35,6 +36,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals (pythonAtLeast "3.12") [

It's fine, I don't mind.
