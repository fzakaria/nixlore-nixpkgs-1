From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.paramiko: 3.4.1 -> 3.5.0
Date: Mon, 23 Sep 2024 09:09:24 +0000
Message-ID: <343916.rc1771025590@nixpkgs.nixlore.dev>
In-Reply-To: <343916.patch.13b28dc48716@nixpkgs.nixlore.dev>
References: <343916@nixpkgs.nixlore.dev> <343916.patch.13b28dc48716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343916#discussion_r1771025590
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -18,12 +18,12 @@
> [...]
> +  version = "3.5.0";
>    format = "setuptools";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-ixUwKHCvf2ZS8uA4l1wdKXPwYEbLXX1lNVZos+y+zgw=";
> +    hash = "sha256-rRHlQNpPVc7dpSkx8aP4Eqgjinr39ipg3lOM2AuygSQ=";
>    };

Could you remove `with lib;` in line 68? (ref: https://github.com/NixOS/nixpkgs/issues/208242)
You can use `lib.licenses.lgpl21Plus` instead of `licenses.lgpl21Plus`.
