From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updfparser: unstable 2023-01-10 -> 2023-08-08
Date: Mon, 16 Oct 2023 08:06:12 +0000
Message-ID: <261344.rc1360279403@nixpkgs.nixlore.dev>
In-Reply-To: <261344.patch.c3fc019082a5@nixpkgs.nixlore.dev>
References: <261344@nixpkgs.nixlore.dev> <261344.patch.c3fc019082a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261344#discussion_r1360279403
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/updfparser/default.nix b/pkgs/development/libraries/updfparser/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation rec {
>    name = "updfparser";
> -  version = "unstable-2023-01-10";
> -  rev = "a421098092ba600fb1686a7df8fc58cd67429f59";
> +  version = "unstable-2023-08-10";

Since the commit is from `2023-08-08` we should name the version accordingly
