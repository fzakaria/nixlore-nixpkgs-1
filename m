From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Tue, 06 Feb 2024 18:58:25 +0000
Message-ID: <285089.c1930569890@nixpkgs.nixlore.dev>
In-Reply-To: <285089@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#issuecomment-1930569890
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek It applies to all new packages using `callPackage` (even before this PR, this is just a bug fix). It's not a problem to require this for a non-empty second argument because we support overriding it for packages in `pkgs/by-name`, see [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults).
