From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.spacy: Use Cython 0.x
Date: Fri, 26 Apr 2024 14:11:34 +0000
Message-ID: <306905.c2079476400@nixpkgs.nixlore.dev>
In-Reply-To: <306905@nixpkgs.nixlore.dev>
References: <306905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306905#issuecomment-2079476400
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at nix-tree, the dependency propagating `cython` is `pkgs/development/python-modules/cymem/default.nix`. Seems potentially conflicting, yet another issue with the "build-time propagation"
