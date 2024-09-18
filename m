From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 1.2.6 -> 1.2.7
Date: Wed, 18 Sep 2024 02:10:03 +0000
Message-ID: <342418.rc1764304157@nixpkgs.nixlore.dev>
In-Reply-To: <342418.patch.5692ac2d21e4@nixpkgs.nixlore.dev>
References: <342418@nixpkgs.nixlore.dev> <342418.patch.5692ac2d21e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342418#discussion_r1764304157
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
> @@ -10,18 +10,18 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "arti";
> -  version = "1.2.6";
> +  version = "1.2.7";

While building locally a test seems to be hung:
`building arti-1.2.7 (checkPhase): test reload_cfg::test::watch_multiple has been running for over 60 seconds`
