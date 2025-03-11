From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove gebner from maintainers
Date: Tue, 11 Mar 2025 12:50:40 +0000
Message-ID: <388952.rc1989195841@nixpkgs.nixlore.dev>
In-Reply-To: <388952.patch.f887c1da0452@nixpkgs.nixlore.dev>
References: <388952@nixpkgs.nixlore.dev> <388952.patch.f887c1da0452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388952#discussion_r1989195841
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      owner = "tpaviot";
>      repo = "pythonocc-core";
>      tag = version;
> -    hash = "sha256-45pqPQ07KYlpFwJSAYVHbzuqDQTbAvPpxReal52DCzU=";
> +    hash = "sha256-0o2PQEN0/Z7FUPZEo2HxFFa+mN2bZnYI++HVu4ONpNA=";

Any reason this was changed in a commit removing a maintainer?
