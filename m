From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Tue, 21 Jan 2025 14:20:24 +0000
Message-ID: <335221.rc1923816378@nixpkgs.nixlore.dev>
In-Reply-To: <335221.rc1922917486@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.rc1922917486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1923816378
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  # Using Python repository source due to missing genson.schema in setup tools.
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-4C25rC4/0p5ltShvcTV2LizYqYZTfAdbBvxfFRcwjjc=";
> +  };

their is a bit of an issue with genson.schema module which was solved in PyPI so it becam best option for fetching code.
