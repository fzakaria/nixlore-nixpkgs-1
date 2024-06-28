From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Fri, 28 Jun 2024 02:21:18 +0000
Message-ID: <322653.rc1658048663@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657133157@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657133157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1658048663
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,14 +1,14 @@
>  {
>    lib,

`lib` is mostly off anyway. It is, roughly speaking just a collection of "macros".
It is not used as a `buildInput` or anything that affects the build.

This is mostly aesthetic at this point.
