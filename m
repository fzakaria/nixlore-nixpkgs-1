From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] junest: init at 7.4.8
Date: Wed, 24 Apr 2024 06:59:33 +0000
Message-ID: <305418.rc1577378543@nixpkgs.nixlore.dev>
In-Reply-To: <305418.r2018971216@nixpkgs.nixlore.dev>
References: <305418@nixpkgs.nixlore.dev> <305418.r2018971216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305418#discussion_r1577378543
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/junest/default.nix b/pkgs/os-specific/linux/junest/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "junest";
> +  src = fetchFromGitHub {
> +    owner = "fsquillace";
> +    repo = "junest";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-9yrQ721fHUxXEZ0mh27SB8yoUH67ltOktUq3kr4qrBc=";
> +  };
> +

i think this package could use `dontBuild = true;` because I don't think it builds anything? https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-stdenv-dontBuild
