From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.clustershell: normalize pname
Date: Sun, 17 Mar 2024 17:57:38 +0000
Message-ID: <296000.c2002555324@nixpkgs.nixlore.dev>
In-Reply-To: <296000@nixpkgs.nixlore.dev>
References: <296000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296000#issuecomment-2002555324
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the identifier is defined here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L2242

i'm confused as to how this is relevant.

> the pname string will be used for the derivation name

and for the name of the build output, which is used by `nix-env`.
