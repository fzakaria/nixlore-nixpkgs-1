From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2r,pythonPackages311.{flupy,vecs}: init at 0.2.51
Date: Wed, 17 Jul 2024 12:10:58 +0000
Message-ID: <326237.rc1680943202@nixpkgs.nixlore.dev>
In-Reply-To: <326237.rc1676070833@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev> <326237.rc1676070833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237#discussion_r1680943202
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flupy/default.nix b/pkgs/development/python-modules/flupy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-Ekh6AI6XRM010PbqPPoG9LKyfLE4v1fQeI9cJuV6/mk=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  buildInputs = [ typing-extensions ];
> +

There's something weird about this package, can't get the tests to start. I'll leave it at import check only.
