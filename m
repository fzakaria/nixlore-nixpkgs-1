From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rendez and reunion: init at unstable-2025-04-20
Date: Sat, 03 May 2025 12:59:48 +0000
Message-ID: <401111.rc2072390851@nixpkgs.nixlore.dev>
In-Reply-To: <401111.rc2062661379@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev> <401111.rc2062661379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111#discussion_r2072390851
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

I will update manually when a release occurs.
