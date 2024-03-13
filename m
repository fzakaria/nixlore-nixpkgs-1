From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.radios: 0.3.0 -> 0.3.1
Date: Wed, 13 Mar 2024 12:37:43 +0000
Message-ID: <295505.rc1523156992@nixpkgs.nixlore.dev>
In-Reply-To: <295505.rc1522705447@nixpkgs.nixlore.dev>
References: <295505@nixpkgs.nixlore.dev> <295505.rc1522705447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295505#discussion_r1523156992
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
> @@ -2,36 +2,59 @@
> [...]
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> +    owner = "xhtml2pdf";

Because semantically they're not the same thing.
