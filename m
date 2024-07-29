From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.python-hglib: Remove nose dependency; modernize
Date: Mon, 29 Jul 2024 10:43:19 +0000
Message-ID: <330739.rc1694999452@nixpkgs.nixlore.dev>
In-Reply-To: <330739.patch.43a5b1e66c17@nixpkgs.nixlore.dev>
References: <330739@nixpkgs.nixlore.dev> <330739.patch.43a5b1e66c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330739#discussion_r1694999452
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -1,24 +1,39 @@
> [...]
> +      hash = "sha256-4gicVCAH94itxHY0l8ek0L/RVhUrw2lMbbnENbWrV6U=";
> +    })
> +    (fetchpatch2 {
> +      name = "fix-tests.patch";
> +      url = "https://repo.mercurial-scm.org/python-hglib/raw-rev/a2afbf236ca8";
> +      hash = "sha256-T/yKJ8cMMOBVk24SXwyPOoD321S1fZEIunaPJAxI0KI=";
> +    })
> +  ];

Could you use the full commit hashes here for URL stability?
