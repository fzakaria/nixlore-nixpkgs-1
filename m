From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifimanager: 3.3.5 -> 4.0.0
Date: Sat, 20 Apr 2024 19:30:50 +0000
Message-ID: <305608.rc1573379648@nixpkgs.nixlore.dev>
In-Reply-To: <305608.rc1573379041@nixpkgs.nixlore.dev>
References: <305608@nixpkgs.nixlore.dev> <305608.rc1573379041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305608#discussion_r1573379648
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
> @@ -5,29 +5,24 @@
> [...]
>      python3.pkgs.setuptools
>      python3.pkgs.setuptools-scm
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> -    send2trash
> -    unicurses
> +  propagatedBuildInputs = [

To make it consistent with the other ones
