From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 16:30:55 +0000
Message-ID: <371541.rc1960101946@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960101946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "petl"
> +  ];
> +
> +  meta = {

changelog missing
