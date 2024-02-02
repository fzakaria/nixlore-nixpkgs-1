From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 01:04:59 +0000
Message-ID: <285660.rc1475392414@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475369022@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475369022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475392414
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14780,6 +14780,8 @@ with pkgs;
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xppen = callPackage ../tools/misc/xppen { };

It's from [RFC 140](https://github.com/NixOS/rfcs/pull/140), which was merged a while back. The plan is to move all packages into the new hierarchy at some point, but currently it's moving step by step. The CI is failing right now because #275539 was merged recently.

There's also a [nixcon talk](https://www.youtube.com/watch?v=vEpjHNZYwkA) if you're interested in a slightly less formal version of the topic. It provides some interesting historical details as well.
