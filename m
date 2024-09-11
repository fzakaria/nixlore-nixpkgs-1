From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: use patched editline
Date: Wed, 11 Sep 2024 03:41:43 +0000
Message-ID: <341131.r2295283788@nixpkgs.nixlore.dev>
In-Reply-To: <341131@nixpkgs.nixlore.dev>
References: <341131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341131#pullrequestreview-2295283788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM in principle, thanks! It feels a little odd to patch this in only here, but since it’s a functional change that hasn’t yet been accepted upstream and Lix is shipping this patch to users it’s probably the approach that makes the most sense.

I’ll give this a day for others to take a look and merge if nobody else has comments; feel free to ping me if I forget.
