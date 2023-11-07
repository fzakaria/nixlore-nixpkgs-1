From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: use python 3.10
Date: Tue, 07 Nov 2023 02:33:52 +0000
Message-ID: <263951.rc1384281741@nixpkgs.nixlore.dev>
In-Reply-To: <263951.patch.b48756c7cfad@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev> <263951.patch.b48756c7cfad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951#discussion_r1384281741
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -8,7 +8,7 @@
>  # buildInputs
>  , graphviz
>  , rizin
> -, python3
> +, python

I'd hate to nitpick this PR too much, but was there a reason for changing this from `python3` to just `python`?

It'll presumably have to be changed back to `python3` when we update cutter to use Qt6/Pyside6
