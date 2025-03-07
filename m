From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fumosay: init at 1.2.2
Date: Fri, 07 Mar 2025 23:30:15 +0000
Message-ID: <388027.rc1985840868@nixpkgs.nixlore.dev>
In-Reply-To: <388027.patch.c927a5be2b17@nixpkgs.nixlore.dev>
References: <388027@nixpkgs.nixlore.dev> <388027.patch.c927a5be2b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388027#discussion_r1985840868
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fumosay/package.nix b/pkgs/by-name/fu/fumosay/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "randomtwdude";
> +    repo = "fumosay";
> +    rev = "baa28c814f45b6b36f7896729e4388ac56fb1136";
> +    sha256 = "sha256-W6cOjYSw7EL5FCfsbmVBMPLGoXXx+7MoWJQEjtmvy/A=";
> +  };
> +
> +  buildPhase = "$CC -o fumosay fumosay.c fumoutil.c fumolang.c -lm -lunistring";

add runHook {pre,post}Install
