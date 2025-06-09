From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: 0.1.4-unstable-2024-07-28 -> 0.1.7
Date: Mon, 09 Jun 2025 01:31:35 +0000
Message-ID: <415018.c2954416444@nixpkgs.nixlore.dev>
In-Reply-To: <415018@nixpkgs.nixlore.dev>
References: <415018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415018#issuecomment-2954416444
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Cosmic, which doesn't support `zwlr-screencopy-record`.

But it did work with `wl-screenrec --experimental-ext-image-copy-capture`.

I'm inclined to merge, but preferably someone would test it with a "supported compositor".
