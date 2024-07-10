From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin: fix build
Date: Wed, 10 Jul 2024 11:34:47 +0000
Message-ID: <326096.rc1672110178@nixpkgs.nixlore.dev>
In-Reply-To: <326096.rc1672078519@nixpkgs.nixlore.dev>
References: <326096@nixpkgs.nixlore.dev> <326096.rc1672078519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326096#discussion_r1672110178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -3,6 +3,7 @@
>    buildPythonPackage,
>    fetchPypi,
>    pythonOlder,
> +  pythonRelaxDepsHook,

Why not?
