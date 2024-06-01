From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: use nose to run tests
Date: Sat, 01 Jun 2024 18:19:17 +0000
Message-ID: <316465.rc1623261407@nixpkgs.nixlore.dev>
In-Reply-To: <316465.rc1623260643@nixpkgs.nixlore.dev>
References: <316465@nixpkgs.nixlore.dev> <316465.rc1623260643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316465#discussion_r1623261407
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -37,7 +37,6 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    nativeCheckInputs = with python3Packages; [
> -    pytestCheckHook
>      nose

Fixed, thanks!
