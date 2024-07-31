From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.http-ece: 1.2.0 -> 1.2.1; modernize
Date: Wed, 31 Jul 2024 21:07:07 +0000
Message-ID: <330771.rc1699108020@nixpkgs.nixlore.dev>
In-Reply-To: <330771.rc1698897808@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev> <330771.rc1698897808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771#discussion_r1699108020
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-ece/default.nix b/pkgs/development/python-modules/http-ece/default.nix
> @@ -2,41 +2,39 @@
> [...]
> -  doCheck = pythonOlder "3.12";
> +  dependencies = [ cryptography ];
>  
>    nativeCheckInputs = [
> -    mock
> -    nose
> +    pytestCheckHook
> +    pytest-cov

Worked perfectly, updated!
