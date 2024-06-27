From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 14:09:23 +0000
Message-ID: <322653.rc1657212216@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657133157@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657133157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657212216
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,14 +1,14 @@
>  {
>    lib,

Historical and aesthetic reasons.

`lib` was (almost) always first since it was split from stdenv.
And since it is almost omnipresent an rarely subjected to overriding, it makes some sense to put it first.

Also, a long time ago, lib was put first (while the other attrs were put in order of appearance).
