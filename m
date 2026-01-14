From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: build from source
Date: Wed, 14 Jan 2026 15:44:49 +0000
Message-ID: <360270.c3750190422@nixpkgs.nixlore.dev>
In-Reply-To: <360270@nixpkgs.nixlore.dev>
References: <360270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360270#issuecomment-3750190422
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you close this PR? Building from source seems the right solution when upstream breaks download links for their pre-built/packaged version.

This was initially not merged, since it sadly was not reproducible (means the hash changed with each build).

While I agree, that this would have been the best bet, in a recent message (3rd January 2026) Phil Beauvoir (the main/sole developer of the project) followed up on a discussion and made it clear, that he does not appreciate 3ed party packaging.
Since I do not think it's wise to maintain a package, which is not wanted by upstream I closed this PR.
