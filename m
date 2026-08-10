From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Drop CAP_NET_BIND_SERVICE capability
Date: Mon, 10 Aug 2026 07:02:11 +0000
Message-ID: <363816.c5236930621@nixpkgs.nixlore.dev>
In-Reply-To: <363816@nixpkgs.nixlore.dev>
References: <363816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363816#issuecomment-5236930621
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is indeed unusual, but I think it should be at least documented somewhere, that it would cause a definite breakage. It does not need to be an assertion error.

I somehow forgot about this PR. Will update this in a bit with a note in the release notes.
