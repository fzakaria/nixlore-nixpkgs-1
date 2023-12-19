From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: `modules.sh` should check JSON output for predictability
Date: Tue, 19 Dec 2023 01:53:07 +0000
Message-ID: <275264.rc1430818690@nixpkgs.nixlore.dev>
In-Reply-To: <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
References: <275264@nixpkgs.nixlore.dev> <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275264#discussion_r1430818690
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/types-anything/equal-atoms.nix b/lib/tests/modules/types-anything/equal-atoms.nix
> @@ -1,5 +1,4 @@
> -{ lib, ... }: {
> -
> +{lib, ...}: {

Very minor, don't reformat if not really necessary
