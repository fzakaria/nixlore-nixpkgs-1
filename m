From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Tue, 01 Apr 2025 14:49:15 +0000
Message-ID: <391319.r2732981105@nixpkgs.nixlore.dev>
In-Reply-To: <391319@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#pullrequestreview-2732981105
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I was surprised to see the binary name `"nixmt"` still hardcoded in this PR, rather than using `lib.getExe`, but IIUC, it has to be this way for backwards compatibility. I believe this can get cleaner in the future when we drop support for backwards compatiblity.

Thanks for iterating on this!

Reviewed-by: jfly <jfly@users.noreply.github.com>
