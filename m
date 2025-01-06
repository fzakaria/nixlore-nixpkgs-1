From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] badchars: 0.4.0 -> 0.5.0
Date: Mon, 06 Jan 2025 01:49:44 +0000
Message-ID: <371253.rc1903415068@nixpkgs.nixlore.dev>
In-Reply-To: <371253.patch.9b4fbc7af923@nixpkgs.nixlore.dev>
References: <371253@nixpkgs.nixlore.dev> <371253.patch.9b4fbc7af923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371253#discussion_r1903415068
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/badchars/default.nix b/pkgs/tools/security/badchars/default.nix
> @@ -1,28 +1,22 @@
> [...]
> -
> -  build-system = with python3.pkgs; [
> -    setuptools
> -  ];
> +  build-system = with python3.pkgs; [ setuptools ];
>  
>    # no tests are available and it can't be imported (it's only a script, not a module)
>    doCheck = false;

add update script, gitUpdater
