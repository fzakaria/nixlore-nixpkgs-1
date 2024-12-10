From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.craft-archives: 2.0.0 -> 2.0.2
Date: Tue, 10 Dec 2024 19:07:45 +0000
Message-ID: <363994.rc1878683792@nixpkgs.nixlore.dev>
In-Reply-To: <363994.rc1878600904@nixpkgs.nixlore.dev>
References: <363994@nixpkgs.nixlore.dev> <363994.rc1878600904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363994#discussion_r1878683792
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
> @@ -43,6 +44,7 @@ buildPythonPackage rec {
>      lazr-restfulclient
>      overrides
>      pydantic
> +    debian

Just so I understand, you mean add another commit that actually renames the package in nixpkgs? Or do something differently here?

Looks like the pname is already set to `python-debian`, it's just in a directory named `debian`, not `python-debian`.
