From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.pykakasi: 2.2.1 -> 2.3.0
Date: Tue, 25 Jun 2024 10:11:06 +0000
Message-ID: <322241.rc1652432764@nixpkgs.nixlore.dev>
In-Reply-To: <322241.patch.8f88b1a07ad5@nixpkgs.nixlore.dev>
References: <322241@nixpkgs.nixlore.dev> <322241.patch.8f88b1a07ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322241#discussion_r1652432764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
> @@ -71,7 +69,7 @@ in python.pkgs.buildPythonApplication rec {
>    ];
>  
>    disabledTests = [
> -    # require networking
> +    # Test require networking

If you do random useless refactorings you should wait for feedback. Typo
