From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spsdk 2.1.1 -> 2.2.0
Date: Tue, 09 Jul 2024 03:43:16 +0000
Message-ID: <321158.rc1669634149@nixpkgs.nixlore.dev>
In-Reply-To: <321158.rc1668282674@nixpkgs.nixlore.dev>
References: <321158@nixpkgs.nixlore.dev> <321158.rc1668282674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321158#discussion_r1669634149
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -1,9 +1,9 @@
>  {
>    lib,
>    buildPythonPackage,
> +  pythonRelaxDepsHook,

Ahh, that explains the merge conflict.
