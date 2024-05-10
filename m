From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Fri, 10 May 2024 16:02:44 +0000
Message-ID: <299245.c2104858040@nixpkgs.nixlore.dev>
In-Reply-To: <299245@nixpkgs.nixlore.dev>
References: <299245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245#issuecomment-2104858040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the two now-merged commits to `texinfo` and `switftpm2nix`, and I redid the commit to `ctagsWrapped` after I took a closer look. So this is a totally new PR.

Sadly there are no maintainers for the `ctags` module. I use it, so maybe in another PR I'll add myself as a maintainer.
