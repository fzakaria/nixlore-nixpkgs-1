From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: Remove `--local-interfaces` workaround
Date: Mon, 18 Mar 2024 21:14:15 +0000
Message-ID: <292126.rc1529287656@nixpkgs.nixlore.dev>
In-Reply-To: <292126.patch.b9343ad4c63f@nixpkgs.nixlore.dev>
References: <292126@nixpkgs.nixlore.dev> <292126.patch.b9343ad4c63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292126#discussion_r1529287656
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/lib.nix b/pkgs/build-support/agda/lib.nix
> @@ -6,7 +6,7 @@
>    * interfaceFile "Everything.agda" == "Everything.agdai"
>    * interfaceFile "src/Everything.lagda.tex" == "src/Everything.agdai"
>    */

The comment here needs updating, as well as the tests in `nixos/tests/agda.nix` (but those seem entirely useless, so probably just remove them).
