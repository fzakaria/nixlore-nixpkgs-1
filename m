From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teams: create the Xen Project Team and rename instances of `Xen` to `Xen Project`.
Date: Thu, 26 Sep 2024 16:02:15 +0000
Message-ID: <344314.rc1777374323@nixpkgs.nixlore.dev>
In-Reply-To: <344314.rc1776572356@nixpkgs.nixlore.dev>
References: <344314@nixpkgs.nixlore.dev> <344314.rc1776572356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344314#discussion_r1777374323
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
> @@ -25,10 +25,7 @@ buildDunePackage rec {
>    meta = with lib; {
>      description = "Xenstore protocol in pure OCaml";
>      license = licenses.lgpl21Only;
> -    maintainers = with maintainers; [
> -      sternenseemann
> -      sigmasquadron
> -    ];
> +    maintainers = teams.xen.members ++ (with maintainers; [ sternenseemann ]);

Done!
