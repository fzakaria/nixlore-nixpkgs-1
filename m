From: "franciscod" <franciscod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweak: extend platforms (linux -> unix)
Date: Tue, 14 Nov 2023 15:55:02 +0000
Message-ID: <267476.c1810507834@nixpkgs.nixlore.dev>
In-Reply-To: <267476@nixpkgs.nixlore.dev>
References: <267476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267476#issuecomment-1810507834
X-GitHub-Login: franciscod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I just noticed the opposite commit, it was failing to build back on 2016:
 https://github.com/NixOS/nixpkgs/commit/ce537c98dede1740986e00c6ffd568cf6bb6718b

Seems like gcc was also missing back then: https://hydra.nixos.org/build/38316344/nixlog/1
