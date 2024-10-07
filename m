From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Mon, 07 Oct 2024 03:27:36 +0000
Message-ID: <346680.rc1789428216@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.c46f9d2a3c94@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.c46f9d2a3c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1789428216
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -17,7 +17,7 @@ let
>    ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
>  in
>  buildBazelPackage rec {
> -  pname = "ibus-mozc";
> +  pname = "mozc";

Thanks for changing this! I forgot about it.
