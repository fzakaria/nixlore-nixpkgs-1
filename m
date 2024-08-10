From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Sat, 10 Aug 2024 21:44:55 +0000
Message-ID: <333314.rc1712749190@nixpkgs.nixlore.dev>
In-Reply-To: <333314.patch.098a7874e21c@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.patch.098a7874e21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1712749190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
> @@ -30,7 +30,7 @@
>    #sundials,
>    superscs,
>    spral,
> -  swig,

Also this change looks logically separate from the Dawrin build change.
