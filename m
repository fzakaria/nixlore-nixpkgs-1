From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.*: more 9.0 -> 9.1
Date: Wed, 09 Jul 2025 13:02:13 +0000
Message-ID: <423752.rc2194982167@nixpkgs.nixlore.dev>
In-Reply-To: <423752.rc2194934949@nixpkgs.nixlore.dev>
References: <423752@nixpkgs.nixlore.dev> <423752.rc2194934949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423752#discussion_r2194982167
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
> @@ -32,7 +32,7 @@ mkCoqDerivation {
>          metacoq.version
>        ]
>        [
> -        (case (range "8.17" "9.1") (range "1.3.1" "1.3.4") "0.1.1")

Thanks for the quick confirmation.
