From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rendez and reunion: init at unstable-2025-04-20
Date: Tue, 29 Apr 2025 06:09:01 +0000
Message-ID: <401111.rc2065558955@nixpkgs.nixlore.dev>
In-Reply-To: <401111.rc2062661379@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev> <401111.rc2062661379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111#discussion_r2065558955
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendez/default.nix b/pkgs/development/python-modules/rendez/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  requests,
> +  stem,
> +  toml,
> +  unittestCheckHook,
> +}:
> +buildPythonPackage {
> +  pname = "rendez";
> +  version = "unstable-2025-04-20";

Thank you @OPNA2608! What if I expect upstream to make releases?
