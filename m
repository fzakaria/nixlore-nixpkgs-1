From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postgresql18Packages: mark as broken without available source
Date: Mon, 07 Jul 2025 12:39:55 +0000
Message-ID: <423189.r2993669656@nixpkgs.nixlore.dev>
In-Reply-To: <423189@nixpkgs.nixlore.dev>
References: <423189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423189#pullrequestreview-2993669656
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the update script invocation now passes successfully. I am unfamiliar with the pg nix packaging, but it does make some sense to move these asserts to `meta.broken` and only hard-throw on using the unavailable sources, not on evaluating them.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
