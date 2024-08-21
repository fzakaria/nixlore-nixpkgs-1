From: "MathisFederico" <MathisFederico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hebg: init 0.2.4
Date: Wed, 21 Aug 2024 14:51:52 +0000
Message-ID: <335566.rc1725201601@nixpkgs.nixlore.dev>
In-Reply-To: <335566.rc1725032313@nixpkgs.nixlore.dev>
References: <335566@nixpkgs.nixlore.dev> <335566.rc1725032313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335566#discussion_r1725201601
X-GitHub-Login: MathisFederico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-11bz+FbnaEVLiXT1eujMw8lvABlzVOeROOsdVgsyfjQ=";
> +  };
> +
> +  build-system = [
> +    git

I thought it was due to the setuptools-scm, but I just tested again and it works without it indeed
