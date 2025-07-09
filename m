From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.*: more 9.0 -> 9.1
Date: Wed, 09 Jul 2025 12:51:32 +0000
Message-ID: <423752.rc2194959438@nixpkgs.nixlore.dev>
In-Reply-To: <423752.rc2194934949@nixpkgs.nixlore.dev>
References: <423752@nixpkgs.nixlore.dev> <423752.rc2194934949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423752#discussion_r2194959438
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
> @@ -32,7 +32,7 @@ mkCoqDerivation {
>          metacoq.version
>        ]
>        [
> -        (case (range "8.17" "9.1") (range "1.3.1" "1.3.4") "0.1.1")

Yes, I accidentally bumped the bound in the previous PR but since the dependency metacoq doesn't compile on 9.1 (it's an OCaml plugin, hence version dependent) I didn't notice the absence of compilation.
