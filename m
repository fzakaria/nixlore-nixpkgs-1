From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jurigged: init at 0.6.0
Date: Mon, 10 Feb 2025 03:27:48 +0000
Message-ID: <378941.rc1948354050@nixpkgs.nixlore.dev>
In-Reply-To: <378941.rc1947298081@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev> <378941.rc1947298081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941#discussion_r1948354050
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "codefind";
> +  version = "0.1.7";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ouyKLAGAOZ6oON/NzDRMqJ+XuKopO8F7IrLAI6ugb7w=";
> +  };

Well, that is not an explanation. Not using fetchFromGithub where possible is just fine.
