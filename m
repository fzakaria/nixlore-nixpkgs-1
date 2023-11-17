From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 8.10 -> 8.11
Date: Fri, 17 Nov 2023 00:01:34 +0000
Message-ID: <267566.c1815518566@nixpkgs.nixlore.dev>
In-Reply-To: <267566@nixpkgs.nixlore.dev>
References: <267566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267566#issuecomment-1815518566
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Racket is not building because `quickscript` fails in nix sandbox https://github.com/Metaxal/quickscript/issues/73

Guix solved it by removing quickscript `register.rkt`
https://mail.gnu.org/archive/html/guix-patches/2023-11/msg01064.html
