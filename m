From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Wed, 02 Apr 2025 20:44:21 +0000
Message-ID: <395287.rc2025569584@nixpkgs.nixlore.dev>
In-Reply-To: <395287.rc2025562902@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev> <395287.rc2025562902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#discussion_r2025569584
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pname = "ormsgpack";
> +  version = "1.9.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "aviramha";
> +    repo = "ormsgpack";
> +    rev = version;

Thank you. I knew your eye for detail would likely find something! Done.
