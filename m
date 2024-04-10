From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 23.12.1 -> 24.04
Date: Wed, 10 Apr 2024 14:45:55 +0000
Message-ID: <302013.rc1559582862@nixpkgs.nixlore.dev>
In-Reply-To: <302013.patch.855607aa20a0@nixpkgs.nixlore.dev>
References: <302013@nixpkgs.nixlore.dev> <302013.patch.855607aa20a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302013#discussion_r1559582862
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-versioner/default.nix b/pkgs/development/python-modules/git-versioner/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "__version__";
> +    rev = "v${version}";
> +    sha256 = "bnpuFJSd4nBXJA75V61kiB+nU5pUzdEAIScfKx7aaGU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];

Where is the package `meta`?
