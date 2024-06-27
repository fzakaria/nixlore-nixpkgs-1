From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 13:22:20 +0000
Message-ID: <322653.rc1657133157@nixpkgs.nixlore.dev>
In-Reply-To: <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657133157
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,14 +1,14 @@
>  {
>    lib,

Why `lib` is breaking `ASCIIbetical` order?
