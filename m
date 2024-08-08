From: "abread" <abread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python31{1,2}Packages.subliminal: 2.1.0 -> 2.2.1, python31{1,2}Packages.enzyme: 0.4.1 -> 0.5.2, python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Thu, 08 Aug 2024 07:51:42 +0000
Message-ID: <333098.rc1708872969@nixpkgs.nixlore.dev>
In-Reply-To: <333098.rc1708552055@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev> <333098.rc1708552055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098#discussion_r1708872969
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enzyme/default.nix b/pkgs/development/python-modules/enzyme/default.nix
> @@ -2,24 +2,27 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1fv2kh2v4lwj0hhrhj9pib1pdjh01yr4xgyljhx11l94gjlpy5pj";
> +    hash = "sha256-fPd5FI2eZusoOGA+rOFAxTw878i4/l1NWgOl+11Xs8E=";
>    };
>  
> +  propagatedBuildInputs = [ setuptools ];

Ah oops, fixed
