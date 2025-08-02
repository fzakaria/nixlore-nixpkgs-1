From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Sat, 02 Aug 2025 21:21:40 +0000
Message-ID: <417132.c3146730459@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3146730459
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proposed a fix for `$NIX_BUILD_TOP` not being a directory in the `dumpVars` function.

- https://github.com/NixOS/nixpkgs/pull/430464
