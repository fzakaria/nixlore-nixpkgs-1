From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] endless-sky: 0.9.16.1 -> 0.10.4
Date: Thu, 14 Dec 2023 11:11:58 +0000
Message-ID: <273995.rc1426580233@nixpkgs.nixlore.dev>
In-Reply-To: <273995.patch.ebc761737e91@nixpkgs.nixlore.dev>
References: <273995@nixpkgs.nixlore.dev> <273995.patch.ebc761737e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273995#discussion_r1426580233
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endless-sky/fixes2.patch b/pkgs/games/endless-sky/fixes2.patch
> @@ -0,0 +1,40 @@
> +diff --git a/source/Files.cpp b/source/Files.cpp

It seems weird to have two patch files here, could we combine them into one?
