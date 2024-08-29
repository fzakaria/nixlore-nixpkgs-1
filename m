From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:12:05 +0000
Message-ID: <335277.c2318036565@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2318036565
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, did the following things:

1. Rebased on `git merge-base master staging` (b4f7fb71438d00539b21f1b1e6968c0eac060127)
2. Updated to put xxd in the main derivation
3. Updated to version 1.3.5 (thanks for resolving the issues upstream, @xyproto!)
4. Added the man page
5. Put @emilazy as a co-maintainer

Haven't done yet: `meta.priority` thing.
