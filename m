From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Sat, 16 Nov 2024 10:46:02 +0000
Message-ID: <354029.c2480519997@nixpkgs.nixlore.dev>
In-Reply-To: <354029@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2480519997
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had the branch-off for `release-24.11` already so I am going to merge this.

There is a failure for `x86_64-darwin` right now but this doesn't matter too much since one of the first changes I will do in the next PR is to reduce the build closure, that should fix this issue.
