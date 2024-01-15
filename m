From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Mon, 15 Jan 2024 19:33:49 +0000
Message-ID: <281054.rc1452696356@nixpkgs.nixlore.dev>
In-Reply-To: <281054.patch.253025b3706e@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev> <281054.patch.253025b3706e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#discussion_r1452696356
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -67,12 +67,13 @@ let
>      # used for non-final snapshots and as fallback for final snapshots that have not reached yet the historic mirrors
>      # please note that this server is not meant for large scale deployment and should be avoided on release branches
>      # https://tug.org/pipermail/tex-live/2019-November/044456.html
> +    "https://mirror.ox.ac.uk/sites/ctan.org/systems/texlive/tlnet"

Oops, that won't build starting from today (CTAN is surely distributing a new `tlpdb.xz` already!).
