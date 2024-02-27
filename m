From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.e3-core: v22.3.1 -> v22.4.0
Date: Tue, 27 Feb 2024 11:17:14 +0000
Message-ID: <290238.rc1504064475@nixpkgs.nixlore.dev>
In-Reply-To: <290238.rc1503363114@nixpkgs.nixlore.dev>
References: <290238@nixpkgs.nixlore.dev> <290238.rc1503363114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290238#discussion_r1504064475
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -24,26 +27,40 @@
> [...]
> -  version = "22.3.1";
> +  version = "22.4.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "AdaCore";
> -    repo = "e3-core";
> +    repo = "${pname}";

Done
