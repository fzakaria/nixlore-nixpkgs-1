From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-six: init at 1.17.0.20250515
Date: Thu, 19 Jun 2025 12:13:55 +0000
Message-ID: <417881.rc2156872457@nixpkgs.nixlore.dev>
In-Reply-To: <417881.patch.d6afa5b5bd70@nixpkgs.nixlore.dev>
References: <417881@nixpkgs.nixlore.dev> <417881.patch.d6afa5b5bd70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417881#discussion_r2156872457
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # Module doesn't have tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "six-stubs"
> +  ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
