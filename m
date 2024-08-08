From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-spec: 3.2.0-unstable-2023-06-04 -> 4.0.0
Date: Thu, 08 Aug 2024 15:55:58 +0000
Message-ID: <333051.rc1709822201@nixpkgs.nixlore.dev>
In-Reply-To: <333051.rc1709688396@nixpkgs.nixlore.dev>
References: <333051@nixpkgs.nixlore.dev> <333051.rc1709688396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333051#discussion_r1709822201
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-spec/default.nix b/pkgs/development/python-modules/pytest-spec/default.nix
> @@ -37,8 +36,6 @@ buildPythonPackage {
>      pytest-describe
>    ];
>  
> -  pytestFlagsArray = [ "--spec" ];
> -
>    pythonImportsCheck = [ "pytest_spec" ];
>  
>    meta = {

Added, thanks
