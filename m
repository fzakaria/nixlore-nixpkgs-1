From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 23.12.1 -> 24.04
Date: Wed, 10 Apr 2024 15:06:34 +0000
Message-ID: <302013.rc1559622819@nixpkgs.nixlore.dev>
In-Reply-To: <302013.rc1559582588@nixpkgs.nixlore.dev>
References: <302013@nixpkgs.nixlore.dev> <302013.rc1559582588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302013#discussion_r1559622819
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-system-certs/default.nix b/pkgs/development/python-modules/pip-system-certs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    setuptools-scm
> +    wheel
> +    git-versioner
> +  ];
> +
> +  buildInputs = [
> +    wrapt
> +  ];

Thanks for catching all these issues. Will be more careful next time
