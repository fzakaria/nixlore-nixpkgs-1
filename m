From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Add support for bootstrapping ppc64-elfv1
Date: Thu, 31 Jul 2025 11:49:45 +0000
Message-ID: <422749.c3139653252@nixpkgs.nixlore.dev>
In-Reply-To: <422749@nixpkgs.nixlore.dev>
References: <422749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422749#issuecomment-3139653252
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r Is the backport being requested to make backporting other rustc changes to stable less manual? Otherwise, I don't see any point in backporting this. None of the other ppc64 PRs that allow getting to the point where bootstrapping `rustc` becomes relevant are being backported to stable, so you wouldn't be able to make use of this.
