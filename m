From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.keras: remove tf-keras dependency
Date: Wed, 02 Oct 2024 13:43:21 +0000
Message-ID: <345793.rc1784556241@nixpkgs.nixlore.dev>
In-Reply-To: <345793.patch.b35a0e8e9396@nixpkgs.nixlore.dev>
References: <345793@nixpkgs.nixlore.dev> <345793.patch.b35a0e8e9396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345793#discussion_r1784556241
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -19,16 +18,15 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "keras";
>    version = "3.5.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> -

I'm not a fan of blanket-removing `disabled`. In this case it is still in sync, and many other contributors do make an effort to keep it in sync.
