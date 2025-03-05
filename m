From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Wed, 05 Mar 2025 15:13:04 +0000
Message-ID: <383432.rc1981598150@nixpkgs.nixlore.dev>
In-Reply-To: <383432.patch.5ae0d557c039@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev> <383432.patch.5ae0d557c039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#discussion_r1981598150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -245,5 +245,6 @@ stdenv.mkDerivation rec {
>        chessai
>        twesterhout
>      ];
> +    broken = true;

That's a regression from master. We should at least add a comment with a short reason.
