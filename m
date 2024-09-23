From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix header colliding with binary in llvm
Date: Mon, 23 Sep 2024 03:12:19 +0000
Message-ID: <331192.r2321072141@nixpkgs.nixlore.dev>
In-Reply-To: <331192@nixpkgs.nixlore.dev>
References: <331192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331192#pullrequestreview-2321072141
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Allows LLVM builds to proceed past name collision with headers. no rebuilds caused. Remove patch once upstream has fix.

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
