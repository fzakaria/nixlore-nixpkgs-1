From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.e3-core: v22.3.1 -> v22.4.0
Date: Mon, 26 Feb 2024 22:02:08 +0000
Message-ID: <290238.rc1503363114@nixpkgs.nixlore.dev>
In-Reply-To: <290238.patch.392d4e668acf@nixpkgs.nixlore.dev>
References: <290238@nixpkgs.nixlore.dev> <290238.patch.392d4e668acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290238#discussion_r1503363114
X-GitHub-Login: mweinelt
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

We're not reusing these names, as they are technically something semantically different.
