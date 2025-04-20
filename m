From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: fix broken symlinks
Date: Sun, 20 Apr 2025 12:56:49 +0000
Message-ID: <382320.c2817158778@nixpkgs.nixlore.dev>
In-Reply-To: <382320@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320#issuecomment-2817158778
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause I'm not completely sure they are guaranteed to be unused. And deleting them specifically feels like a short term fix, that might bite us in the future.
But also shipping them if they are seemingly not needed currently is wasted storage, so if wished I can make the fix delete the symlinks instead.
