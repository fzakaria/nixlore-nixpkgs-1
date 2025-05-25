From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ptable: remove
Date: Sun, 25 May 2025 22:11:37 +0000
Message-ID: <410898.rc2106319729@nixpkgs.nixlore.dev>
In-Reply-To: <410898.patch.a002df160c43@nixpkgs.nixlore.dev>
References: <410898@nixpkgs.nixlore.dev> <410898.patch.a002df160c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410898#discussion_r2106319729
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
> @@ -11,7 +11,6 @@
>    click,
>    prettytable,
>    prompt-toolkit,
> -  ptable,

nit: might make sense to split in 2 commits:
- `python3Packages.softlayer: remove unused ptable dependency`
- `python3Packages.ptable drop`

Nix changes look fine, and my closure checker only found softlayer as dependent. But lets wait for eval to make sure!
