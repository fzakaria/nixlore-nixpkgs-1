From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Wed, 17 Jan 2024 13:38:17 +0000
Message-ID: <279949.r1827318314@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#pullrequestreview-1827318314
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Any reason why you switch to `openexr_3` in the derivations instead of passing that in as the `openexr` attribute? I was under the impression that's generally preferred to make overriding easier.
Apart from that, it looks like `openusd` is working with these changes.

Reviewed-by: ShaddyDC <ShaddyDC@users.noreply.github.com>
