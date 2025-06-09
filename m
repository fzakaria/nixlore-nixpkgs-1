From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: improve error messages a little bit
Date: Mon, 09 Jun 2025 19:36:50 +0000
Message-ID: <415388.c2956783799@nixpkgs.nixlore.dev>
In-Reply-To: <415388@nixpkgs.nixlore.dev>
References: <415388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415388#issuecomment-2956783799
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spot the Qyriad 👍🏻 ;-)

The diff looks good to me. I'd be interested in merging a thorough copy-editing of all these `buildEnv` strings.

As I understand it, this "does the same thing" as the Nix code in `libstore/builtins/buildenv.cc`. I'm not _particularly_ fussed with the two or three (counting Lix) strings not being in exact sync.

1. Have I got that right about the overlap?
2. What would future better errors look like?
