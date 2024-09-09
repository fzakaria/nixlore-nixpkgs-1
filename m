From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] python312Packages.notebook: 7.2.0 -> 7.2.2
Date: Mon, 09 Sep 2024 01:54:33 +0000
Message-ID: <340240.rc1749457321@nixpkgs.nixlore.dev>
In-Reply-To: <340240.rc1749380607@nixpkgs.nixlore.dev>
References: <340240@nixpkgs.nixlore.dev> <340240.rc1749380607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340240#discussion_r1749457321
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -17,28 +17,28 @@
> [...]
>    pname = "notebook";
> -  version = "7.2.0";
> -  disabled = pythonOlder "3.8";
> +  version = "7.2.2";
> +  pyproject = true;
>  
> -  format = "pyproject";
> +  disabled = pythonOlder "3.8";

I don't mind if others delete it, but I don't actively delete it because I think it's a piece of meta-information.
Also, since this is a backport, there is no need to pick such a refactoring unless it is necessary.
