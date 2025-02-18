From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support fixed-point arguments via lib.extendMkDerivation
Date: Tue, 18 Feb 2025 20:46:47 +0000
Message-ID: <382550.r2624994979@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550#pullrequestreview-2624994979
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, looking forward to

> This PR doesn't address the existing overriding issues of the buildRustPackage arguments (such as `cargoHash`). They will be addressed in subsequent PRs with the help of `finalAttrs`

I guess such a PR will be rather similar to what is done in #194475/#354999, maybe they could even be rebased on top of this PR (but it might be easier to just do it from scratch).

Reviewed-by: amesgen <amesgen@users.noreply.github.com>
