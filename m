From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamspeak5_client: 5.0.0-beta77 -> 6.0.0-beta2; teamspeak refactors
Date: Wed, 05 Feb 2025 19:19:36 +0000
Message-ID: <377748.r2596770450@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748#pullrequestreview-2596770450
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff LGTM except a few nits. We should never re-use `pname` anywhere else. Please fix the suggestion I added and I'll merge this.
