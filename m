From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.10 -> 24.03
Date: Sat, 30 Mar 2024 15:02:00 +0000
Message-ID: <300251.c2028097388@nixpkgs.nixlore.dev>
In-Reply-To: <300251@nixpkgs.nixlore.dev>
References: <300251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300251#issuecomment-2028097388
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beat me to it!

Assuming this builds on clang (currently building on aarch64-darwin) you can remove `fetchpatch` from the inputs now that the clang patch isn't needed.
