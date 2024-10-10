From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: 6.8.3 -> 6.8.6
Date: Thu, 10 Oct 2024 00:18:03 +0000
Message-ID: <347606.rc1794414346@nixpkgs.nixlore.dev>
In-Reply-To: <347606.rc1794401301@nixpkgs.nixlore.dev>
References: <347606@nixpkgs.nixlore.dev> <347606.rc1794401301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347606#discussion_r1794414346
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -15,19 +16,20 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ setuptools ];
>  
>    propagatedBuildInputs = [
>      packaging
>      setuptools
> +    setuptools-scm

Followed the same setuptools pattern assuming it had to be propagated along setuptools
