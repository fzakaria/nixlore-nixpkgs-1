From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.svgdigitizer: init at 0.12.6
Date: Wed, 09 Jul 2025 11:58:42 +0000
Message-ID: <423464.rc2194835623@nixpkgs.nixlore.dev>
In-Reply-To: <423464.rc2194740917@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev> <423464.rc2194740917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464#discussion_r2194835623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgpathtools/default.nix b/pkgs/development/python-modules/svgpathtools/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "svgpathtools";
> +  version = "1.7.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mathandy";
> +    repo = "svgpathtools";
> +    rev = "v${version}";

Thanks!
