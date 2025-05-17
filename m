From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Sat, 17 May 2025 20:31:20 +0000
Message-ID: <407728.c2888572340@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2888572340
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll give it a check soon. Yeah, not adding aliases was my fault, missed them given all the cleanup before. Probably fine to backport this with the aliases if my build passes and everything is fine.

From a long term perspective, it's probably wise to completely drop the z3_4_15 package and just make it `z3` if we need to add aliases for every version hereafter. I'd prefer only biting off aliases we need.
