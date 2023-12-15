From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Fri, 15 Dec 2023 08:29:14 +0000
Message-ID: <270997.c1857476785@nixpkgs.nixlore.dev>
In-Reply-To: <270997@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#issuecomment-1857476785
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `repo = pname;` suggestion was based on https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming, more specifically:

> There are a few naming guidelines:
> - The pname attribute should be identical to the upstream package name.

and [5.3k other files in the repo](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22repo+%3D+pname%22&type=code).

I'm new to nix and nixpkgs so I don't know if the consensus/best practices have changed.
