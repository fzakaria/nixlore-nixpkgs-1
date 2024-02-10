From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313.pkgs.installer: Fix build
Date: Sat, 10 Feb 2024 15:00:42 +0000
Message-ID: <287761.c1937026735@nixpkgs.nixlore.dev>
In-Reply-To: <287761@nixpkgs.nixlore.dev>
References: <287761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287761#issuecomment-1937026735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Seems pretty early, we're not going to recurse into python313Packages for a while, but it is of course reasonable to allow playing with it.

>  That is transitive dependency of pygobject3 among others.

Hopefully not yet.
