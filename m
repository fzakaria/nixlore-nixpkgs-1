From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Wed, 24 Apr 2024 21:16:20 +0000
Message-ID: <306077.c2075859763@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2075859763
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We decided a long time ago to pin all references to Zig in packages, since it is not stable enough.

In other words, always use `zig = zig_0_12;` when possible.
