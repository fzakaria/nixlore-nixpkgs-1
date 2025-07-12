From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Sat, 12 Jul 2025 09:18:14 +0000
Message-ID: <424357.rc2202465929@nixpkgs.nixlore.dev>
In-Reply-To: <424357.rc2202393887@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.rc2202393887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2202465929
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "sourceperl";
> +    repo = "pyModbusTCP";
> +    rev = "v${version}";

OK, done
