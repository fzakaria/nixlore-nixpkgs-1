From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Fri, 10 May 2024 23:45:46 +0000
Message-ID: <308090.c2105387477@nixpkgs.nixlore.dev>
In-Reply-To: <308090@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#issuecomment-2105387477
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash commits that belong to the same: package, nixos module, nixos test.


Always squash commits like:
> [Merge branch 'NixOS:master' into service-rke2](https://github.com/NixOS/nixpkgs/pull/308090/commits/cd8df77acb754cb182f2f9ea23276e857f1a1369)

Order commits as:
1) Package
2) NixOS module
3) NixOS tests

(It's the order the dependency happens.)
