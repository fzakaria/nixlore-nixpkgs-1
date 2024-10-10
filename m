From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: 6.8.3 -> 6.8.6
Date: Thu, 10 Oct 2024 01:21:52 +0000
Message-ID: <347606.rc1794444296@nixpkgs.nixlore.dev>
In-Reply-To: <347606.rc1794401187@nixpkgs.nixlore.dev>
References: <347606@nixpkgs.nixlore.dev> <347606.rc1794401187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347606#discussion_r1794444296
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -15,19 +16,20 @@
> [...]
>      inherit pname version;
> -    hash = "sha256-iIVHsBi7JMNq3tUZ6T0+UT1MaqC6VbfMGv+9Rc8Qdiw=";
> +    hash = "sha256-f8lZ5I5uxdWvi9Am9p9eJNCLPLirs0IXb1q4AwzAfXo=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];
>  
>    propagatedBuildInputs = [

Thanks, aligning with python terms on python packages seems like a great move
