From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 14:13:33 +0000
Message-ID: <322653.rc1657218956@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657133157@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657133157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657218956
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,14 +1,14 @@
>  {
>    lib,

My bias is for alphabetical ordering, but I can understand the need of `ASCIIbetical`. Since it is the alphabetical ordering that computers do.

A newcomer with no historical context, can instantly understand alphabetical ordering. And having to explain some historical context for the person getting `lib` right (whatever that is) is extra work. I'd rather not have to explain to newcomers why `lib` is not ordered. I also find it weird myself. It feels off.

You can still keep `lib` as first, since having all other items `ASCIIbetical` ordered still makes sense.
