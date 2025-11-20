From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-cursor: cleanup, 1.0.0 -> 2.0.0
Date: Thu, 20 Nov 2025 22:19:38 +0000
Message-ID: <415064.r3490215371@nixpkgs.nixlore.dev>
In-Reply-To: <415064@nixpkgs.nixlore.dev>
References: <415064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415064#pullrequestreview-3490215371
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have anything against the rename, but am unsure wether it should be done.
I wouldn't move clickgen to the top of the inputs as there is usually `{ lib, stdenv, fetchFromGitHub, ...}`. I'm not sure if there is a rule for that though.

Otherwise it looks good to me. Thank you!

Reviewed-by: SchweGELBin <SchweGELBin@users.noreply.github.com>
