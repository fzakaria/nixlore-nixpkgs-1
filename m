From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: 0.138.0 -> 2.2.1
Date: Sun, 02 Mar 2025 21:29:06 +0000
Message-ID: <382472.c2692916835@nixpkgs.nixlore.dev>
In-Reply-To: <382472@nixpkgs.nixlore.dev>
References: <382472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382472#issuecomment-2692916835
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is using `finalAttrs` now recommended/preferred over `let in / inherit`? Is there a tracking issue or documentation for it?

I'm not 100% sure whether there's a consensus that `finalAttrs` is always recommended over let-in or rec when it comes to using `version` in `src` specification. As for `meta.changelog`, `finalAttrs.version` is definitely better than the non-overridable ` version`.
