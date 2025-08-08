From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Fri, 08 Aug 2025 18:43:38 +0000
Message-ID: <418309.rc2263769903@nixpkgs.nixlore.dev>
In-Reply-To: <418309.rc2255397435@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.rc2255397435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2263769903
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  websockets13 = websockets.overrideDerivation (oldAttrs: {
> +    src = fetchFromGitHub {
> +      owner = "aaugustin";
> +      repo = "websockets";
> +      tag = "13.1";
> +      hash = "sha256-Y0HDZw+H7l8+ywLLzFk66GNDCI0uWOZYypG86ozLo7c";
> +    };
> +  });

i'll need to check, but im pretty sure it is not a hard requirement
