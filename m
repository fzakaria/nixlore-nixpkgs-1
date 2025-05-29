From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {copier,corallium,ctt}: make copier a package, add ctt and dependencies
Date: Thu, 29 May 2025 03:03:30 +0000
Message-ID: <295245.rc2113084137@nixpkgs.nixlore.dev>
In-Reply-To: <295245.patch.d85f21672d87@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev> <295245.patch.d85f21672d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245#discussion_r2113084137
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  git,
> +  python3,

in this file all occurances of `python3` should be `python`, I think that is what nixpkgs-vet is hinting at. worked locally (note: nixpkgs-vet works on the head git commit so create a fixup commit or rebase before running it)
