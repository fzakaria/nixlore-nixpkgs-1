From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] charmcraft: init at 2.6.0
Date: Wed, 17 Apr 2024 09:36:41 +0000
Message-ID: <303369.rc1568539159@nixpkgs.nixlore.dev>
In-Reply-To: <303369.rc1568536365@nixpkgs.nixlore.dev>
References: <303369@nixpkgs.nixlore.dev> <303369.rc1568536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303369#discussion_r1568539159
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
> @@ -1,26 +1,28 @@
> [...]
> -, pytest-subprocess
> -, requests-mock
> -, hypothesis
> -, git
> -, squashfsTools
> -, setuptools
> -, setuptools-scm
> +{

It was - reverted for now and just added the test changes.
