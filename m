From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 13:22:55 +0000
Message-ID: <369323.rc1899541378@nixpkgs.nixlore.dev>
In-Reply-To: <369323.rc1899537817@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.rc1899537817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899541378
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/gcc14.patch b/pkgs/by-name/cg/cgdb/gcc14.patch
> @@ -0,0 +1,13 @@
> +diff --git a/configure b/configure

ah `config/readline_check_version.m4` main is missing an int return type.

[edit] eh, still failing.
