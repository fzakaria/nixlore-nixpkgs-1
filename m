From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: 6.8.3 -> 6.8.6
Date: Thu, 10 Oct 2024 01:22:44 +0000
Message-ID: <347606.rc1794444686@nixpkgs.nixlore.dev>
In-Reply-To: <347606.rc1794403307@nixpkgs.nixlore.dev>
References: <347606@nixpkgs.nixlore.dev> <347606.rc1794403307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347606#discussion_r1794444686
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -15,19 +16,20 @@
> [...]
>  
>    propagatedBuildInputs = [
>      packaging
>      setuptools
> +    setuptools-scm
>    ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
>  
>    # There aren't tests

Regarding non-existance of tests can't look into it right now UnU will leave that unresolved
