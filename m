From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.15.8 -> 1.16-RC1
Date: Sun, 02 Mar 2025 15:55:54 +0000
Message-ID: <383090.c2692792405@nixpkgs.nixlore.dev>
In-Reply-To: <383090@nixpkgs.nixlore.dev>
References: <383090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383090#issuecomment-2692792405
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fails to load download-manager plugin as:

Ah, no, looks like download manager is broken fir a while. `-RC2` already works with `git bsiect` pointing at https://github.com/lwindolf/liferea/commit/a33d641660d0f1c9d45f074faa3ccaa9f31fb71e

Proposed the update as:
- https://github.com/NixOS/nixpkgs/pull/386409
