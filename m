From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updfparser: unstable 2023-01-10 -> 2023-08-08
Date: Mon, 16 Oct 2023 08:15:24 +0000
Message-ID: <261344.rc1360290491@nixpkgs.nixlore.dev>
In-Reply-To: <261344.rc1360279403@nixpkgs.nixlore.dev>
References: <261344@nixpkgs.nixlore.dev> <261344.rc1360279403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261344#discussion_r1360290491
X-GitHub-Login: trofi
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

Good point. Fixed version.
