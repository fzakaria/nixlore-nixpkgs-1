From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: init lib.fallback
Date: Tue, 11 Feb 2025 20:46:51 +0000
Message-ID: <380605.r2610005556@nixpkgs.nixlore.dev>
In-Reply-To: <380605@nixpkgs.nixlore.dev>
References: <380605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380605#pullrequestreview-2610005556
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you link to some example code that would benefit from this?

Not a fan of the weak typing, there's no precedent for "truthy/falsy" in `lib`, and I'm not missing it, because it can give confusing results.
