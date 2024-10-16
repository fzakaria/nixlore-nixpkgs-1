From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Wed, 16 Oct 2024 17:00:13 +0000
Message-ID: <348697.rc1803492042@nixpkgs.nixlore.dev>
In-Reply-To: <348697.rc1802109503@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev> <348697.rc1802109503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#discussion_r1803492042
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -25,17 +26,15 @@
> [...]
>    pname = "pyqt6";
> -  version = "6.7.0.dev2404081550";
> +  version = "6.8.0.dev2410141303";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";
>  
> +  # This is dangerous, how can we get web archive to archive the URL?

The source would be cached by hydra. And adding archive urls in the future wouldn't cause rebuild. Good enough for us now.
