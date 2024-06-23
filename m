From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: accept fixed-point function argument
Date: Sun, 23 Jun 2024 08:48:18 +0000
Message-ID: <321791.c2184906315@nixpkgs.nixlore.dev>
In-Reply-To: <321791@nixpkgs.nixlore.dev>
References: <321791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321791#issuecomment-2184906315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are actually quite a few places where overriding `version` and `src` later isn't going to be correct, see `git grep -n -- '-X=g' pkgs`.
