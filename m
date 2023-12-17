From: "tsheinen" <tsheinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: set meta.mainProgram
Date: Sun, 17 Dec 2023 17:03:24 +0000
Message-ID: <275017.rc1429213143@nixpkgs.nixlore.dev>
In-Reply-To: <275017.rc1429210489@nixpkgs.nixlore.dev>
References: <275017@nixpkgs.nixlore.dev> <275017.rc1429210489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275017#discussion_r1429213143
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sassc/default.nix b/pkgs/development/tools/sassc/default.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>      description = "A front-end for libsass";
>      homepage = "https://github.com/sass/sassc/";
>      license = licenses.mit;
> +    mainProgram = pname;

yeah thats true -- looks like something like 20 packages use pname including the one i picked at random xd.  I think it's equivalent, just a matter of convention?  I can change it if it would be better
