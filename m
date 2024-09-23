From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.paramiko: 3.4.1 -> 3.5.0
Date: Mon, 23 Sep 2024 09:38:10 +0000
Message-ID: <343916.rc1771068506@nixpkgs.nixlore.dev>
In-Reply-To: <343916.rc1771031663@nixpkgs.nixlore.dev>
References: <343916@nixpkgs.nixlore.dev> <343916.rc1771031663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343916#discussion_r1771068506
X-GitHub-Login: Conni2461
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

we are fine with maintaining it, doing this kinda already. i've also done the last bump
