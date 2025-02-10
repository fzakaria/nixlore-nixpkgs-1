From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: align rocq-core version on overrides
Date: Mon, 10 Feb 2025 12:45:16 +0000
Message-ID: <380871.rc1948993591@nixpkgs.nixlore.dev>
In-Reply-To: <380871.rc1948966394@nixpkgs.nixlore.dev>
References: <380871@nixpkgs.nixlore.dev> <380871.rc1948966394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380871#discussion_r1948993591
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -95,6 +95,7 @@ let
>  self = stdenv.mkDerivation {
>    pname = "coq";
>    inherit (fetched) version src;
> +  exact-version = args.version;

Well, me too actually, took me a few trials to get it right ;-).
