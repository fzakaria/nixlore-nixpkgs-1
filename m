From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 20:20:09 +0000
Message-ID: <398600.r2765561199@nixpkgs.nixlore.dev>
In-Reply-To: <398600@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#pullrequestreview-2765561199
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit contains both the move to `by-name` and some of the modernization changes: I'd split it into a pure move then modernization (which could probably be squashed into the next commit which does more modernization).
