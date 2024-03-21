From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.editdistpy: add tests
Date: Thu, 21 Mar 2024 22:28:37 +0000
Message-ID: <297794.c2013961040@nixpkgs.nixlore.dev>
In-Reply-To: <297794@nixpkgs.nixlore.dev>
References: <297794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297794#issuecomment-2013961040
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this fancy mechanism just to avoid a circular import in test-dependencies?

Yes, something like that. I looked up how other packages solve this problem, like [uvicorn](https://github.com/NixOS/nixpkgs/blob/b06025f1533a1e07b6db3e75151caa155d1c7eb3/pkgs/development/python-modules/uvicorn/default.nix#L67C3-L67C11) and found the information in the [nix manuals](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests)
